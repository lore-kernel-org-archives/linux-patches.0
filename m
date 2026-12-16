Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438655;
	b=oQAWfj0g8eAvqUr6mfG/ldxex8Nj5RXYspN5Mo9V+mj0xZiKd86wEVNgtcj1piHL7Y7i
	 lQBrcQI047Napibzh8Ma07LS9aknO4Al3aEFRjvFc+tY4jhvirMWUwjLv5idq8KI3qMLZ
	 RCBB4caBm5R4AkELbjnFr23lMpIgUuRRq5m8o+jn0tmmw7xIdMDXC8SyzxPTtnphSopDA
	 zDMjjx+DPYxkuCrgwhiY4+jZoqSKreqDphtGMfHidniEpXc3OsPqHCHF/rVBixhlBQtBM
	 7M0+NKXfHXOFsG6dj32bKs32bfozcj8IrAxI65zB4X7QXJOcIeEBIktkmcUuW0JWaHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438655;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qw/Dg54EE0JJLtlxaYFdjfJj90JExZKPkRHVycFAmMk=;
	b=dK9Z5WD4XlY1I4zIDYbDk1dVWsz+LS4iNRRJcHH3mUiIURInJQaUmPPYZjXkXa90S/67
	 1LN3SJSqpx+jSnVz5gPVxstvqosJNq5xW61RkllhiBRi+qookpdBscRFduX+k6pOU7KAi
	 0d9Xv6yavBSXNNJVzRiv9w5U4IoMZSgzTcwjl1WdRjX0zB3f01f2mu98cA+0HQxAE9eUe
	 SwS0keZMW8ZtQhk3rKcaWD+4hnlqstUbgAVDZWxh2+CFMUJVkI6V7tob8ZHGMkgO4iDpK
	 NYcU2BNZIbkb1DcxftVMBMOTjm2ExZd+4KLDQMMPh9UW+y0diXiuIxySQ6xvNQvlb/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jaQ930IW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA2F606A31D;
	Wed, 16 Dec 2026 16:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jaQ930IW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ECB91F00936;
	Wed, 16 Dec 2026 16:30:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438655;
	bh=qw/Dg54EE0JJLtlxaYFdjfJj90JExZKPkRHVycFAmMk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jaQ930IW8uYjhS8V6TwNRWF8PpcUjiwhubmjBna9YMAGaI/wrrFLoHoIV4pVpZEHb
	 DMAK1TX+DHL4+/IibZ/aDqYE+SIdZpoxekShcGd9hmWafraeYK6dM7RIAOiImdCCtn
	 xfaQ8Hy/BjsX2dxWGPPIwZIt7GZedxmo50QhR92Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [PATCH 6.18 419/986] Bluetooth: btrtl: Return -ENOMEM if bt_skb_alloc() fails
Date: Wed, 16 Dec 2026 15:44:38 +0100
Message-ID: <20261216145339.182165345@linuxfoundation.org>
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


