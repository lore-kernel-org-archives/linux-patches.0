Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436876;
	b=K/ks02YJmAs0eMk5yAYef7yloUcAjN5gjTmZoPLSDYAxB/rbe9apIOxub1tkCzsAZQTG
	 vxsmLw5APygThtZltFdfG40zskFzBZQexBiaG79ZWicOCiCfUX8RAa2wfdCjntCYNVwrC
	 LMNaR25GZpNRUqYd1b2mx3I1Zy0CHwdTHCDlNL436rHXLLhqmBRjeFkdh4LUFMM21Dffm
	 S+wQ51A1dwVcgbpOaaCgmZgYA2A0dMq/5cVj/0haB+1zesZS9iC2wQgCYusMf8kaqecEE
	 q8cd8f0iXP1YUiPi5Lo2W+XN3Aw8Hu0V8c2qZw3dHeCULJfMvehHPJhgR/8mdMfD4MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436876;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WinuR8IAKvPrPAn2/6t4sVpSRIT3yQsbPMMp5+KGw5o=;
	b=Ul64hHXgom0Wb1++455eqix7bnGGQomf1yX5PdYdrOGDirGTIL6IZ4PBV1x16i4VoeCi
	 8wxIV8pwgPi3gdbIBknfUgVSxOwk01wBDtcVuR3/8HXq3p0Cj8vVjrSLi+qSEItktJCjH
	 Xsu9D7H6cyQP2a1LjkTaRujAJUheP8Oi7gJTqHpW0+Hqj7xXG7smE6LH/2ZP8g6KtSptz
	 4hxeV+oCcndxYn34oIezmJRDjR87LhDMeZr4GrchBjKm7zVEcYy/cNKxdBB+I2JYBoW0Q
	 XvKN13aeM3s1MEITun6Gz2OIXOC+GQlQkLP36H1amwbA7uiE+KQ8VQWugfbfHAIdk5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DV2+7nJC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85249606A32F;
	Wed, 16 Dec 2026 16:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DV2+7nJC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91A691F00936;
	Wed, 16 Dec 2026 16:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436876;
	bh=WinuR8IAKvPrPAn2/6t4sVpSRIT3yQsbPMMp5+KGw5o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DV2+7nJCS5bd5GALzTNRHEB5RmSePt1L1wbUikDspTEvZysa9b27h0mOZZj/+xiYg
	 E1XKSkbAABT4VfnY3e6HfMHciLgniR5Jsb8RxcJSolJKKA+oNdbSB9R6pyToFLRivR
	 zI5Fia17COYCLJzTFerEZVJeIGb4ST7WQTGe1m9I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Westen <davidlwesten@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 088/986] net: wwan: iosm: return the callback result of synchronous tasks
Date: Wed, 16 Dec 2026 15:39:07 +0100
Message-ID: <20261216145331.768871581@linuxfoundation.org>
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

From: David Westen <davidlwesten@gmail.com>

[ Upstream commit 0bb7528278b631f6aecc80eb526d862ffa89cf87 ]

ipc_task_queue_send_task() is documented to return the callback's
result, but returns 0 whenever the callback succeeds.
ipc_protocol_msg_send() uses that result as the message ring slot that
points to its on-stack response, so a timeout clears slot 0 and leaves
the real slot pointing to the returned stack frame. A late reply then
calls complete() on it:

  BUG: unable to handle page fault for address: fffffffffffffff8
  RIP: 0010:complete+0x9c/0x2b0
  Call Trace:
   <IRQ>
   ipc_protocol_msg_process
   ipc_imem_tq_irq_cb
   ipc_task_queue_handler

Return the callback result. The other callers see the same values as
before.

Reproduced on an XMM7360 by forcing pipe open and close timeouts.

Fixes: 3b575260cb86 ("net: iosm: bottom half")
Signed-off-by: David Westen <davidlwesten@gmail.com>
Link: https://patch.msgid.link/20261127034849.11770-1-davidlwesten@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wwan/iosm/iosm_ipc_task_queue.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/wwan/iosm/iosm_ipc_task_queue.c b/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
index 852a99166144f..bf894f32d2373 100644
--- a/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
+++ b/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
@@ -162,10 +162,8 @@ int ipc_task_queue_send_task(struct iosm_imem *imem,
 			copy, size, is_copy);
 		if (is_copy)
 			kfree(copy);
-		goto out;
 	}
 
-	ret = 0;
 out:
 	return ret;
 }
-- 
2.53.0



