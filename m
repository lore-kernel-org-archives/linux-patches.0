Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443887;
	b=2u8CX/C7+zy0EqCBb3Bpn/qPK447XupTzB63mwQVRst0iJcbNiiOUN/FAmougOShWsgS
	 A9u50jcTFvFDxKKqGnpnkz0KF4ZYrV98xV2ee8EHKJiG5zyVlSR0bc+tuIjyc4pmkSvSY
	 zUkiVkT3tmEwWUQle8j2w9hiL1DKQdNUZRokguJhRFSUrUaiIXiKzhfM47uRnLXa31l2T
	 khLDXJ/cudwsLsMWsx8Jnr00MD8d7cxsSFgn5LFQtGlt9hq2O5qXdAUSVd9mW9jNjMTeM
	 367gHzSbJAEnxt5Zr+xcC9DNgfnEfvWeskgzovkVmFTT4CC1D1/xIxR+bcDVo8oRKew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443887;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ddvwpxNEORvjS7BRxTS8YwOHLav1CayhEsqsx/N0q28=;
	b=SeCjMJD59fNAALKls3GfNcUNmr0WaYsGlCr54ZPdbvwxf1VMgaedCQXoVD0jylM7rikg
	 mZUFDFhlLqi0V4VLMPTUkU2pEFmnrwKjWx8/m3iJSJhlyL959wUvXLLN8jeeURw+hwHaW
	 DU8xTOSpPCHpzoOC4I8HyP+dkVHNGUrZsp/NiVjrvLTA7wvMILq1zW+HRmUFPSBPA1lMy
	 KA8Wo31xGGCmuuKNjM9DT8Yu4hNy6z3C3ipO+Fvc9v3dEsVqlyavOXNZDTgGMATQvV8fi
	 /mDaUa05zr5IKp58gKWWX3UgLkUhK3u6VqRFvmWoKMGWkxDy0HcFbunlPXSOUEaz/Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qy3t7n34;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D53606A33B;
	Wed, 16 Dec 2026 17:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qy3t7n34
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB5981F00936;
	Wed, 16 Dec 2026 17:58:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443887;
	bh=ddvwpxNEORvjS7BRxTS8YwOHLav1CayhEsqsx/N0q28=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qy3t7n34is1zdFUdrDPY21iRHcmzOsip0GdaCy/H+DyTjbgf7lgysmh4VaXHNsDvb
	 YoQb2OACzesxuBdNebW+QmcphS83T8+s8rjnXAZ+239w4w6lDLBJoUycfX5DNuhdxE
	 qvz1hvm7cIj6fN85RVDzegCNzvxKe5vgnZRMskLQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Wentao Liang <vulab@iscas.ac.cn>
Subject: [PATCH 6.6 546/631] Input: pinephone-keyboard - fix firmware node reference leak
Date: Wed, 16 Dec 2026 15:52:02 +0100
Message-ID: <20261216145308.713437114@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


