Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441315;
	b=g3U1SMLlcCotvXZBqriyN7+cIF4KHECY8aQLEnR8Nx8qs8NrVcb3nLnwaDBor0oP8zTJ
	 Xr5OrD+gNdPzVj3zDYlJqW3/fjCAZAnPAMHmzH8G/xWAk8AMDGiTwYY4mTJNdsYjlUsjM
	 jkwmo/yuvch8X6ZBwaL+ehHTFUZIgK/RJFl8xksnbGKpFd9cOlY+WQGcteNwhRMjkxK69
	 yhTzDCCF5i1SvkCUGdeidBEkzKjnGd7gRNzFanKLJmEJqqhNuivFvug9xyYkemDZOw1IL
	 JsrNZtwjk3YEY32p+B+xCSzyQ9wjkau0zP7v+o74T1y1B8TAefLLMYAnh4o8qUScjmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441315;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rYuxul+gjibB3Xrv36zH8vuuv6cKxxZEcuZPy8Elqcs=;
	b=fMajhFV0E7hlVb2g756uWzT1Ok5hB9jwAXQYhqUT+QQeXD2wwNxS+6MIT6C10HXZAjPp
	 FeHXp7iNBEf9pOITCZsx2fV5UoTsiyqIWF5ZQfvaVp9Y4Bk2+lNN7RM5Z7p3CN+Udhj1Z
	 Ap8aJFse8Ihq8ToDv3ImYH5gUPGzBdIVyVYVetULOXh3oKLdNTEU3rw5oFAzBhih0rxUZ
	 pWQga9dIz7YGBncIBi0RvPk9RPqdwDdSeRVhwuMTb2u+N2Ypr5MNVFu3BN0bd96K8irNc
	 N+YTHGrwOvLdVfoH/X/3kxs/I1ArZtXdVXWXsLaK+iJVJ/apJdL+wSNzBZuuNQ7Ug/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X4HT909f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF8D606A322;
	Wed, 16 Dec 2026 17:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X4HT909f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B6311F0156C;
	Wed, 16 Dec 2026 17:15:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441315;
	bh=rYuxul+gjibB3Xrv36zH8vuuv6cKxxZEcuZPy8Elqcs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X4HT909fPDU9Mf1RA8nUxPg3pBsWihjCvjwPVInIPQ1uRTx0IaomAUTMJ5MMLCZ3U
	 NjzKjrIkz87BgR0iaHzMEW0pX+m2e0k/dMotT/fGSemrl4WFG22xYYHWXu52YolQUq
	 7mX07cLpgGwf6RK9JrM/+KZRGcSF+/OGCjgHqhPM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [PATCH 6.12 379/747] Bluetooth: btrtl: Return -ENOMEM if bt_skb_alloc() fails
Date: Wed, 16 Dec 2026 15:47:29 +0100
Message-ID: <20261216145316.238690485@linuxfoundation.org>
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


