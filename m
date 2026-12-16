Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442046;
	b=5R3lKCvOg2Jd8FOtbNIQFZ05M4cbAxj3aenfXS2u1ZZHS3dg9Q/3pbqRGwTpKyi6HTya
	 /KllyqvxoanTB+dowNwi2IlP/qDHOisBZ8L9Ap9ZhIJpCFjpHcCEYxlfrbNDPfLLEWeJJ
	 nOGG7/aBOeiv+J9UTvh2ud5g/s1/qO5sbhDNh6oPP9prIZxIT6rdXmJXDfRAotD4ZIKUo
	 wSynbJ6M1HBjNvPr3FSVkIYgdrGrzjHa1SnXrqZ3Q2DFK0oxglyedyH30B+uR3d/JPHQF
	 +20Y2JZjJpC/AFn5/fEQEmrX0zMuHNmqxU07qUZZtUyVpCF6MjyEgWZ0+RSwqWOLY8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442046;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n10lGGCIkwH2c4h9ilrygEXyVUOz8q9BKcSyUvACspQ=;
	b=JeVVMugMVuqTFL6Un/yDu8aEcQGwCoLFppIdT0Qh1umj1lvxdCzRYgHytctlfEoOH9TA
	 RWtzfnQVxS7pYe+jTY4MGFHO2LTstYIcP9iGVOSrHRGeOdJKOxArbuN94+IUfO2/QJQs3
	 JeQDpgjKOQ5Cwgr5mznSj75FBLRKoNG7GroUMR9r0+IInLPG9NUoJ65CXpOrqQWqUwUvl
	 lg/xmbdkRExxQAawFPPTXdEdBHONnUnMHBMK2lpuHfg1r1PeeGjI8vMz1Cnq6q2773ITQ
	 h5EIKQ2JKkwSuD46BHPUP+mufmZaB4iJYjCUajKfSxgTnjFNfpyTccWNLWluLljT/Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MRC8qUgs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF47606A31D;
	Wed, 16 Dec 2026 17:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MRC8qUgs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A99B31F01562;
	Wed, 16 Dec 2026 17:27:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442046;
	bh=n10lGGCIkwH2c4h9ilrygEXyVUOz8q9BKcSyUvACspQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MRC8qUgso4cnPFaAF9m4Z6YUSyu7xV99ELmOjGskw3W2AQwFh2i6py6yG5SC/eJj/
	 Vv6z895UDEZ0dkNLzlpCYk74QGUCOjmQDqGDWmzea9Mh4NyWpvyyVj9e4CfCrZxwOe
	 gkiC6jjPf6tUDv9jkUGkFpTeN6ZzSCvg8L8hoa6Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Wentao Liang <vulab@iscas.ac.cn>
Subject: [PATCH 6.12 642/747] Input: pinephone-keyboard - fix firmware node reference leak
Date: Wed, 16 Dec 2026 15:51:52 +0100
Message-ID: <20261216145322.794624375@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


