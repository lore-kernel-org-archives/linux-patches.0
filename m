Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440985;
	b=XUYbx3Qfm1JYgI3TRXzO9beh17TxHop4Osj0Fb71rwhg6SWQZgGM6frUHAy1d0cyEN8t
	 daMMDuSQp+67vZETRS46nd32F1seezeOfGb7/rZJGI7M6VwoF2aTcnPaypHBlbKcduz/+
	 6ZuyvBdHdmXayW26jMle55QxzZXntUj/9qsHg2y2Lo3VmsE7a2DlxmsmWhqYYUxULvg48
	 alr1Qu2SJ7PSNdesLEefLksB90LIvVd33FS+9tE+Z2uAGK7kWiqEVWqhTFTuDchKzi8/t
	 k6zT6wj4aXfWvz1q0rDIiVlrSLAMNRJieoe886dDvLClYOtFSFIlNPT6b6887ObGUUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440985;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rt3ZVcJG9D/NGVCPHbA7zHCbGhEc5jP6oTZP6cFe9II=;
	b=IIn+nf9EyHYVCE4/+1yuW/xfp5OPIeSLOEmclqSzU/jfXUfJiI0Ohx9DnuqfJGOZbbZJ
	 BXsg9ruc878CfP5g2hLwhBZey8XCR1cavMoMeNu88tTT81q0tJP5hpP3JB6+bNo9Ew9jf
	 LDC5dCVagpDVtdZhNvrsvc69c/67sdi1ogfl+Z2CRFIWGEMW63gZDhA2p7fJW6aR8rAM7
	 akVZPc6puUDdBZ9k+k7bfQip3c3GxszdYHxwDMDRZ/Zf5TqwdIkm8TS8Zqe+98QHPpq51
	 ZwH/LecFr7OGLPSJfGXtoXmmBY0ccLX8fByDyW4yS+i/Yogk09ZLP532gVLpZ9JrZDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mMCBopkT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A423606A31D;
	Wed, 16 Dec 2026 17:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mMCBopkT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B3A81F00936;
	Wed, 16 Dec 2026 17:09:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440985;
	bh=rt3ZVcJG9D/NGVCPHbA7zHCbGhEc5jP6oTZP6cFe9II=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mMCBopkTH6oOlJgZKu8OZsOcRDJeL+bkn16ieKiyc22b/ziq+oX207e/AwbYIHq24
	 OnCnMc9TO5R0Fb0r2+HjIxCwxKV2ck8nH/IWhYndPqMGZlwq38zcL/J+SbxQ45f6zp
	 Yhxm+11hQlcoVfUYEp0IXDkpkuThaUahEhXdYJrk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 225/747] bpf, sockmap: Clear the redirect target before the sk_msg prog runs
Date: Wed, 16 Dec 2026 15:44:55 +0100
Message-ID: <20261216145311.901294748@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit e4c2fe0b9a6206420cc71e1ba4675238b43cb18f ]

bpf_msg_redirect_{map,hash}() store the target in msg->sk_redir, without a
reference. After the prog has run, sk_psock_msg_verdict() makes SK_PASS a
redirect if this field is set. But tcp_bpf_send_verdict() runs the prog
again on a cork, and on the rest of a partly sent message. Nothing clears
the field between runs. Thus SK_PASS without a new target is a redirect to
the old target. If that sock is already free, this is a use after free.

Clear msg->sk_redir before each run, as the skb verdict paths do with
skb_bpf_redirect_clear(). Only SK_PASS without a target changes. It now
sends the data on psock->sk. Then sendmsg() can return another value. A
redirect that applies to more bytes uses psock->sk_redir, with its own
reference. The counts msg->apply_bytes and msg->cork_bytes stay as today.

Fixes: e5cd3abcb31a ("bpf: sockmap, refactor sockmap routines to work with hashmap")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261102072112.4160195-13-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skmsg.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index 19539b822885c..e0b3bde567a38 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -936,6 +936,13 @@ int sk_psock_msg_verdict(struct sock *sk, struct sk_psock *psock,
 
 	sk_msg_compute_data_pointers(msg);
 	msg->sk = sk;
+	/*
+	 * The prog may have run on this sk_msg before: it is a cork, or the
+	 * rest of a message of which only a part was sent. The target of that
+	 * run is not the target of this run, and the sk_msg holds no reference
+	 * to it.
+	 */
+	msg->sk_redir = NULL;
 	ret = bpf_prog_run_pin_on_cpu(prog, msg);
 	msg->sk = NULL;
 	ret = sk_psock_map_verd(ret, msg->sk_redir);
-- 
2.53.0



