Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439562;
	b=06ziqGKx9KpJ9kgMxo4tGnbZq4XiXu08OOKqsqy0XjdxBw40L1QIYe6a5waMWS5UKBXK
	 UzF9Tn3ch29ziEk/xVbIkDEAtJ9xnZ8zTWLcQHAcf4D+ArZMxKO2ag+BkAFlCrEJxEXLT
	 q2CrlSs1IVC+1ZN6ZczwLWPnXkpgfe1P4s9fiZex9KsaX6rgQILWEgtiyQ2Jek0bhUjyP
	 7Rg89LKtZB75kNe3Wj9IUsUhg8cKZhPzv9fY27XZrAZLR0JtrscuvsfZoFyLS2jSS1JP/
	 2i+ETx5dbWFNeGu8CLnNc0gYSc20sE2HqK4IiWmtiMbcLA5x6albdmXj1U9qatrOdpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439562;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PcjBviwTMD2eGZnmJiOq0FaZI+XGXpQ1lqZ8rE4Z7UE=;
	b=U9HkFAL/yK/MnucEqdUKw8Azx66Pu9zU5WsfxF1n17bWVMUug5g2SSv5nhkVeMb+XS0Y
	 JWPJMP9XE1TjdiLc3dWaFtkqnNBoYWhKs/9QiTqfbF+1e+1XGO1tb8XAln9h1xX/mvOSJ
	 xQ79ud8orcZcA5DMeLFDSdktm6VtlVESzEyhSdOxPgWnL2uAICazW7smCf59ldMtWCu+H
	 VFvAfAW/zf4IdXxebb0TF1rUCdWTJPIIpYxgFsmAu0PEpfULZo/7ZD4DklF9X17Ut0i+3
	 VfDKzERUEs4Nar6F8litNcQf13VZakSufa0vIj2KyoTv5rfjIcyl6JGDKy5NEQfqimQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="y6+Jw/Qj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B53D3606A31D;
	Wed, 16 Dec 2026 16:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y6+Jw/Qj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D03281F00936;
	Wed, 16 Dec 2026 16:46:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439562;
	bh=PcjBviwTMD2eGZnmJiOq0FaZI+XGXpQ1lqZ8rE4Z7UE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y6+Jw/Qj3aMD8IThweCPXYnr3bNDJMaFd/si4sRKlFMf1S+d8OPunAJ2wkQj1DDC9
	 xmgfXPfNA/mp3yBk/pUlqoF3t+GGeNvn4unfcRTusQlO3eu9kl2lNd8E3n/tHKhfj8
	 aZIJ4Ot2lXKqgH2I79tlI1+JsjOkARypoWSaFQmg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Wentao Liang <vulab@iscas.ac.cn>
Subject: [PATCH 6.18 741/986] Input: pinephone-keyboard - fix firmware node reference leak
Date: Wed, 16 Dec 2026 15:50:00 +0100
Message-ID: <20261216145346.675907466@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Wentao Liang <vulab@iscas.ac.cn>

commit 7b4177c6edc89f3626798007704cb730d225fd94 upstream.

of_get_child_by_name() returns a reference which is stored in the
adapter's device but never released, leaking one reference on every
probe.

The adapter device needs its firmware node while it is registered, so keep
the reference for as long as the adapter lives: register the release as a
devres action before the adapter is added, so that it runs after the
adapter has been removed.

While here, use device_set_node() so that dev.fwnode and dev.of_node point
to the same node.

Fixes: 63c5eb157cfd ("Input: pinephone-keyboard - support the proxied I2C bus")
Reported-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Closes: https://lore.kernel.org/all/aqwBtYAcIiwSSMmK@google.com/
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Link: https://patch.msgid.link/20261106110332.422167-1-vulab@iscas.ac.cn
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/keyboard/pinephone-keyboard.c |   18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

--- a/drivers/input/keyboard/pinephone-keyboard.c
+++ b/drivers/input/keyboard/pinephone-keyboard.c
@@ -318,13 +318,18 @@ static void ppkb_close(struct input_dev
 	ppkb_set_scan(client, false);
 }
 
+static void ppkb_put_fwnode(void *data)
+{
+	fwnode_handle_put(data);
+}
+
 static int ppkb_probe(struct i2c_client *client)
 {
 	struct device *dev = &client->dev;
 	unsigned int phys_rows, phys_cols;
 	struct pinephone_keyboard *ppkb;
 	u8 info[PPKB_MATRIX_SIZE + 1];
-	struct device_node *i2c_bus;
+	struct fwnode_handle *fwnode;
 	int ret;
 	int error;
 
@@ -372,15 +377,20 @@ static int ppkb_probe(struct i2c_client
 
 	i2c_set_clientdata(client, ppkb);
 
-	i2c_bus = of_get_child_by_name(dev->of_node, "i2c");
-	if (i2c_bus) {
+	fwnode = device_get_named_child_node(dev, "i2c");
+	if (fwnode) {
 		ppkb->adapter.owner = THIS_MODULE;
 		ppkb->adapter.algo = &ppkb_adap_algo;
 		ppkb->adapter.algo_data = client;
 		ppkb->adapter.dev.parent = dev;
-		ppkb->adapter.dev.of_node = i2c_bus;
 		strscpy(ppkb->adapter.name, DRV_NAME, sizeof(ppkb->adapter.name));
 
+		error = devm_add_action_or_reset(dev, ppkb_put_fwnode, fwnode);
+		if (error)
+			return error;
+
+		device_set_node(&ppkb->adapter.dev, fwnode);
+
 		error = devm_i2c_add_adapter(dev, &ppkb->adapter);
 		if (error) {
 			dev_err(dev, "Failed to add I2C adapter: %d\n", error);


