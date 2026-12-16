Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442601;
	b=thrZmzKpFPde45Wt/fyXAFUEYkHTIDk/b9gC5aveHvk5jscCkiyuVuhsycPyXlhsFmmi
	 u5J0yyLkaHScncnQ97zdpFuvrq65Uk4WsbYGqBnQzZP3nYiIVPaVCFsXfobSbmCO8kWbL
	 i5VcBPM1z52QfkM85j7+gWaPddDQ52wjiHLP+zRZ94BCkFULyjKmjwaTtQroKsOE/DWUt
	 mcIFi1owVi1Fcbtpg+Msk41UnCDYLMmUtb5cM5T27M4j/A8HKY59DLRf2PEZ1CU36rR79
	 b99sdJ/MbzY4dAihA6rXknjWXooRVSrVN3g0+nmvgt0y/HABhLd31KggbQPKc3GA8hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442601;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HMjg4qF+kdoF4lwIlJOljRzgjvx3kqGDWlam9x3c6h0=;
	b=vIcjb6akAAv39Ziw4LKMenOP87lbruip+JBc2XGOhUJOtjNUw36ZSFmyQUTBhMMNQH4Y
	 v2yXZLomanJHGgHbc0K2490nUw1oq17XDhbYyfqSiAmdjClrLcyGAdAWdapNftAL/cFQP
	 ZDTRDVxkUSbUXj+ZoYoLaFAT//lCNkv/jtn1ZP8XZFGH1Dn+ey2dmvGu545+YBobcnrDj
	 pRm2igMdVJ0q19xWQTeJHMXXR5srQUnaFCWDz/GPuGaoJrNRJ4CoTLQF3qRlMUMnxRBrh
	 xQKfT++RgxGwc2Ab5pwmZEk9lcyNv6yMDXrehTmOp+ovWO77yOuxGsIOE0IcILHRk1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ujJPyW8b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C679A606A322;
	Wed, 16 Dec 2026 17:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ujJPyW8b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 269DB1F0156D;
	Wed, 16 Dec 2026 17:36:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442601;
	bh=HMjg4qF+kdoF4lwIlJOljRzgjvx3kqGDWlam9x3c6h0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ujJPyW8bmdkzozpF2N+Wt10hedy9vNNsz/zF8qfjXaKA14/NvujZ4qfkKBhe71TNi
	 qtphXGyt1xT1AA4jwgNt3nTMXfKbD6ILoOqtDKnGarg0qj1C4UAmUWZPIujVf9A2XE
	 OLcNOXi/ULMi7gqfa+tXejRAVeFzv/51xjp+DTsY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Westen <davidlwesten@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 094/631] net: wwan: iosm: return the callback result of synchronous tasks
Date: Wed, 16 Dec 2026 15:44:30 +0100
Message-ID: <20261216145256.589347426@linuxfoundation.org>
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



