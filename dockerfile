FROM rabbitmq:3.9-management
RUN apt-get update && \
apt-get install -y wget

RUN wget https://github.com/rabbitmq/rabbitmq-delayed-message-exchange/releases/download/3.10.0/rabbitmq_delayed_message_exchange-3.10.0.ez && \
mv rabbitmq_delayed_message_exchange-3.10.0.ez plugins

ENV RABBITMQ_DEFAULT_USER service-queue
ENV RABBITMQ_DEFAULT_PASS 123456789

RUN rabbitmq-plugins enable rabbitmq_delayed_message_exchange
EXPOSE 5672
EXPOSE 15672