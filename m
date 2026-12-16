Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443208;
	b=AfOEhYEKvFInZq8bOeYlY1lk4Lr+hOU2yPM5BGvqHAUytYERCRDLrviTVnmqFOwB8//O
	 iSBpRDjBqTrx1zcLmeT3iXTU1k4to5P3ed8i2M2Mw8bYEEdkGP/2FtWFBpCfZEOLnRpUg
	 3nKelL49GK0GOr4vkvGGmnlr6r+zkKIDM2oZFt79hwj8ENZkz3NPHdW8FEBNCwNoTwgHh
	 9qLbM1sspyPOQ9aOypyQkicjAwhd53y7mbJePCtMEgsVK4zQ+qIepbFDawbaQkkaes+uM
	 EYXFp87g39bXopUSMyMdImzutx2k5uKO783ZeUC897mf212Ri+uoM4LOIhOJo0AZImA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443208;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TCblDNifb+feACamz31rc705vOQsWrEMs5G/86m3nsc=;
	b=oEeYao7EXq4Pmwd4HU9Kj8FWqEr2IFmSCeMjVh9CqOgOPxlnDD6qt0N7mqNR+H7ZXVRE
	 olhjTKxWkhrvcgNlfKlZJrGTWZ3ImbntfJUWLAnvGfg93Nn3FS+w2B/m9nWv15Y3gJPea
	 fvF3xMCQKHGw+gaQc32IE1ft+zMZyZ2dWhQt7FGX64ARukLFQTjTZTrSJTLC3crDN0Da7
	 m9Xa6LbeI9zk6lbkGhSHUeEoP7OpIVIwsP5sEz2NcQAUJd5DaFFHV4RFIzZ1ZfUxwwxHX
	 ZeBNIjb9ZMGsx54YOJvB9YH7kXJ7ZxhDUadLH8yBMix4NRbjm9cVOVHX9tGh/r3p47Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UC3JONJN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33686606A31D;
	Wed, 16 Dec 2026 17:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UC3JONJN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 824281F00936;
	Wed, 16 Dec 2026 17:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443208;
	bh=TCblDNifb+feACamz31rc705vOQsWrEMs5G/86m3nsc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UC3JONJNT2tr1NJn/EFOIlxvaIXsIpP1jTF6QqAw7KrFxUuo/an5sULCtEVmoeloe
	 i9BGIf53yH159hHszqlgyrTjz1vgi1cfIcNueKt/nkVB7a8MGYJizsseb6DE1upVhK
	 TI4LBgqwe1gSYRZsjSnVjv2vJwmTtC1Yw6QmuLXs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [PATCH 6.6 304/631] Bluetooth: btrtl: Return -ENOMEM if bt_skb_alloc() fails
Date: Wed, 16 Dec 2026 15:48:00 +0100
Message-ID: <20261216145302.135669501@linuxfoundation.org>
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

From: Tzung-Bi Shih <tzungbi@kernel.org>

commit fc4527d1e1b655a61824cb02a9e07753d90fdf47 upstream.

If bt_skb_alloc() fails in btrtl_initialize(), it jumps to `err_free`
without updating `ret` (which is 0 from earlier calls).  As a result, it
returns ERR_PTR(0) (NULL) to its caller, leading to a NULL pointer
dereference in btrtl_download_firmware().

Set `ret` to `-ENOMEM` before jumping to `err_free`.

Fixes: 9a24ce5e29b1 ("Bluetooth: btrtl: Firmware format v2 support")
Cc: stable@vger.kernel.org
Signed-off-by: Tzung-Bi Shih <tzungbi@kernel.org>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/bluetooth/btrtl.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/bluetooth/btrtl.c
+++ b/drivers/bluetooth/btrtl.c
@@ -1112,8 +1112,10 @@ next:
 
 	if (btrtl_dev->drop_fw) {
 		skb = bt_skb_alloc(sizeof(*cmd), GFP_KERNEL);
-		if (!skb)
+		if (!skb) {
+			ret = -ENOMEM;
 			goto err_free;
+		}
 
 		cmd = skb_put(skb, HCI_COMMAND_HDR_SIZE);
 		cmd->opcode = cpu_to_le16(0xfc66);


