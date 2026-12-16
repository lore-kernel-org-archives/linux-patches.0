Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434835;
	b=1xKLeWbTRJS192zzferR8mpnjlsb7TpF3r5DO2mUVYNKsQouG5iJMYWa9IBpM0Pm2b+i
	 iG6iVx6lJDyo34E89RTeD4MhB0yKraUWx+bjY41eJFVeCMHUK2f/Qa7nIfiu7hnmcBAXr
	 aItjBzz+HNU0wnTedNa7semblQTdmMAo8MHtFzi1oD2ggV+HAhXMoq244mXxB8PejwZdN
	 efsaEdCSfTeU4Pr/gKJdM5sx7PsJ81PbOKmk6RJ4h0BF4jIwSrJqJAPxn1qRKyVuyO9nV
	 Q/coIYjVG9SgSMe4rt975K9hRgVItwoodyTIKDBUMsCOVMIJti7t4g0VJoEzOOsbPQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434835;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nch7ogbCEN7R6RDNtanmrIYZQHCyN1szVc4FbUm54x0=;
	b=xdYm10HWBuxpa8H81FR4czpfCi7pp1F4qgbghzaE4zZyIMPNjggchSogm4qm27Qw9Wqb
	 0rnhZ6CxRnuBVFS3ArTHN+VrlzuUkjKhgwlw3G8eyxSah86c0Eq/VMYCmzebyJptRir5I
	 RP6Wa63Yrci6L+8o1PtZ5CHVPLTbig1uomVUTshib6Rnk5y1MYIczdnMzgVYAEfJS0miZ
	 wmPZiC7AiPbUf6tiy6nST/lxMCEREpYoV/Vebln9CgkgAwvV56/zEJOtwlXYd/jxUZBdD
	 kXijLB8bri63pl0NndLLWg36QzC28eH1mO31gmHFKG6ht8gRHn2mqyKjJHPqIdpAEaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LQ6p87Bu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC42606A31D;
	Wed, 16 Dec 2026 15:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LQ6p87Bu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26BB21F00936;
	Wed, 16 Dec 2026 15:27:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434835;
	bh=nch7ogbCEN7R6RDNtanmrIYZQHCyN1szVc4FbUm54x0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LQ6p87BuS+R72DBX7WhF2cjXs++i1bYPM4FG94QjRe0bL7EX98LqErA9hZfk7OBhh
	 KWe8B5DIPcLGt1IN2YXj0oA+wFKiAUAPC6B9B19oChmWrJRHD/K1F+RSkyV5KocaUU
	 X7nKLfQ5YbjAn/xV42HDN1HCsIrAwj04+GE5JuRo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [PATCH 7.3 0485/1124] Bluetooth: btrtl: Return -ENOMEM if bt_skb_alloc() fails
Date: Wed, 16 Dec 2026 15:43:46 +0100
Message-ID: <20261216145354.626518690@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1144,8 +1144,10 @@ next:
 
 	if (btrtl_dev->drop_fw) {
 		skb = bt_skb_alloc(sizeof(*cmd), GFP_KERNEL);
-		if (!skb)
+		if (!skb) {
+			ret = -ENOMEM;
 			goto err_free;
+		}
 
 		cmd = skb_put(skb, HCI_COMMAND_HDR_SIZE);
 		cmd->opcode = cpu_to_le16(0xfc66);


