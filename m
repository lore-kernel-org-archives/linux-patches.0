Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442802;
	b=HDJZTlJxV0iQiwvoQnHHlS3VJ3aDYXcLwCsTbCJgUA49J8hDIweVTrVN0mR5XSvVP4f+
	 ZUtL5ZDvXBhONzjH/847KYXiI73sWcGytrDUACVSW3oCjcHwRx7FfXLk5mDaC45nyFWPb
	 uvCJqz7pFtMCgnazsLaXJH9X83AjARYrD1yVjEMdU/CwsLB3SjkG5UDlzI0wOPwAp7aMQ
	 rzN2QOl1BiyFvjbv8jiJMHczwaUi1ZaUpnVSRMBiTsmllz/QUM9nytgzeRqb7AeBtYX0A
	 hlqZjYgso6nsRVc1jxr/jp+INWrgLa11ko5kjqTHKuW7yIDep2YAL7d7meYB8Jhh4HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442802;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I2AX7IvxtOS3RkbcbPmE2zNjYHJ8zUBYIHpBoXWR5yw=;
	b=d12dYqgtPKDaVcWoGHrcLcdmGY6hI2Ig7d/ytnakQq1LlYlESKivlnEzJwNiFq8uw+Ee
	 GvSkETdD+f5dPFSXhXi9dmXDxORHiqyZYTOqiO/6gaMnyTtkCs44I12vPDrsMLMaSviaG
	 vVV1Mu1dGaS/aIcpRW/wdKBygvNPbPlS+MtRx6orLqmgPnkWbTVTiTQ4GYK03mOPl7Lf8
	 mbRSFcyv93aqSls5D0O6UAJT7JKLtdj7A2Sv0I/rAYqSMrvRXZNy7BgUJy1bdbZDoecay
	 Bv9/GxZi7fHdQSokBqhjsh2MUtMk64hKYgRwTxObN5TT1++Z5RruJ4pOZweGhmuGYUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NGRZGh0H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E522C606A31D;
	Wed, 16 Dec 2026 17:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NGRZGh0H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DB991F00936;
	Wed, 16 Dec 2026 17:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442801;
	bh=I2AX7IvxtOS3RkbcbPmE2zNjYHJ8zUBYIHpBoXWR5yw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NGRZGh0HuEJytch2xJw3KTHMFf+d5nHZ7DsxNLTnjPeIH70YzW2YNxO/F4jMMunPt
	 uFqUgbdZk7FqrlSSuZd5/KH1PicxQQDQpuhB+VKqnQ05uou3xBkNpGUCo9AU1gFQw+
	 qNlS1kKBypJ/BOXN8n8HO4VrVqcUAh5kEQTMtApA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 167/631] bpf, sockmap: Dont let an SK_DROP verdict stick
Date: Wed, 16 Dec 2026 15:45:43 +0100
Message-ID: <20261216145258.581724109@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

[ Upstream commit 436c4cfa071e1b48aae94dcd73b69ef6fca2eba3 ]

The verdict of an sk_msg prog is valid for one message, or for the bytes
that bpf_msg_apply_bytes() requests. These bytes can come from many
sendmsg() calls. Thus tcp_bpf_send_verdict() keeps the verdict in
psock->eval and runs the prog only when psock->eval is __SK_NONE. The code
that resets psock->eval is after the switch statement, but the __SK_DROP
branch returns before that code. Then sendmsg() drops all subsequent
messages with -EACCES and does not run the prog.

Reset psock->eval when apply_bytes is 0, as the __SK_REDIRECT branch does.

Fixes: 4f738adba30a ("bpf: create tcp_bpf_ulp allowing BPF to monitor socket TX/RX data")
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: John Fastabend <john.fastabend@gmail.com>
Link: https://patch.msgid.link/20261102072112.4160195-3-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_bpf.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index 46f5ed7a163ea..9f03bf13cbc69 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -512,6 +512,9 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
 	default:
 		sk_msg_free(sk, msg);
 		sk_msg_apply_bytes(psock, tosend);
+		/* The verdict holds for apply_bytes, not for ever */
+		if (!psock->apply_bytes)
+			psock->eval = __SK_NONE;
 		*copied -= (tosend + delta);
 		return -EACCES;
 	}
-- 
2.53.0



