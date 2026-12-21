Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869837;
	b=vdxRP6RAR34C6kkW2hvqaUMpazD3iHmL78VSM5LM1tosGH4FekwsLN4qRzDsApCXgDon
	 ru+MCPSssTvXOBNHZ2Lw47HLYYn0lpmCp25gQBnfsCiZuV5QkP3yGfMKErY3UNH7lu2AO
	 hL6cFu3LL7nagX5qxo9SkkpTEUK4us254WitDGtIdJj8AiDPkzueHvsM/eHiqeAqYNZ51
	 bHpwomlbVHFgdJ+XQNJKJJIyqX2BQ4vqMl9YHRFdd/1CKZX4ef9pKcUl6Sz1tBRzti4a9
	 YD9fUIPbiEyxcwP4aNa9KaQZ0DneOX6jhx6xdbA4mEpOm7fgKbfP3/qdB2pUF970XKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869837;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=95zmHs1loL0N039LEwWPP9wKryuS+f0iqOBUv5ZQEMQ=;
	b=RN/c0YgMk1uBkMFMRCaHe4+5bNYNgpLLr/2/C7P2TOOs0iNdYFrAZwjoXDqd1QyxiUPP
	 /zU9fYBtelGVxUzo5BH0LXEUAUwqfTOLxq6lFW6w7teoMXlNV0muaLSjvQkwb/cuppYIJ
	 kqH19vqnxPPpunCza2Aa3hL7kR9YQ/g/8ezY3X3vylC0nD1UkCn0RqF1krXvC1/VqVZda
	 APpLCwVsuqRQuRcyqKgRU161x0Cj3uxeYlbrUv4q3bynQDRhUoxf7QVRDZ/ViK2zBDUrq
	 13/X+60uOt09vaFU90EhGYvE2H27yjk86mQ06ou0WWAN8e5GhFKg26wLrvcW0/DqXZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a8GNHwub;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53FD606A31A;
	Mon, 21 Dec 2026 16:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a8GNHwub
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11C741F000D9;
	Mon, 21 Dec 2026 16:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869837;
	bh=95zmHs1loL0N039LEwWPP9wKryuS+f0iqOBUv5ZQEMQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a8GNHwubwuO7tCnnkistf9S8opCLdS3nEVSQ9JzxCHd703e1V3WIp1cKYOaTQWPFA
	 aMTyZ9XcE07dOIc/1pCiLFIl+gMmoC8TGf624Ro0RD0TV+2lMgFk33tpdgJTsH/6YL
	 rNeNLPnsJ4gJ/JaXFQUJ4GIVHQTBDOGFN+j2JK34=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Timo Keller <tkeller@linux.ibm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: [PATCH 6.18 196/336] s390/uvdevice: Fix UVC bit for retrieve secret ioctl
Date: Mon, 21 Dec 2026 16:52:17 +0100
Message-ID: <20261221155107.925777812@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Timo Keller <tkeller@linux.ibm.com>

commit 469ba189fa834858a7202f567fca2ee1ba09384b upstream.

The retrieve secret ioctl is mapped to the retrieve attestation
measurement UVC bit instead of the retrieve secret UVC bit. As a result,
supp_uv_cmds reported by the info ioctl shows the retrieve secret ioctl
as supported by the Ultravisor based on the availability of the
attestation UVC, not the retrieve secret UVC.

Use BIT_UVC_CMD_RETR_SECRET.

Fixes: 99961593e364 ("s390/uvdevice: Add Retrieve Secret IOCTL")
Cc: stable@vger.kernel.org # 6.13+
Signed-off-by: Timo Keller <tkeller@linux.ibm.com>
Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/s390/char/uvdevice.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/s390/char/uvdevice.c
+++ b/drivers/s390/char/uvdevice.c
@@ -40,7 +40,7 @@ static const u32 ioctl_nr_to_uvc_bit[] _
 	[UVIO_IOCTL_ADD_SECRET_NR] = BIT_UVC_CMD_ADD_SECRET,
 	[UVIO_IOCTL_LIST_SECRETS_NR] = BIT_UVC_CMD_LIST_SECRETS,
 	[UVIO_IOCTL_LOCK_SECRETS_NR] = BIT_UVC_CMD_LOCK_SECRETS,
-	[UVIO_IOCTL_RETR_SECRET_NR] = BIT_UVC_CMD_RETR_ATTEST,
+	[UVIO_IOCTL_RETR_SECRET_NR] = BIT_UVC_CMD_RETR_SECRET,
 };
 
 static_assert(ARRAY_SIZE(ioctl_nr_to_uvc_bit) == UVIO_IOCTL_NUM_IOCTLS);


