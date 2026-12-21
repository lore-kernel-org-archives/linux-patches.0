Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870195;
	b=Neu5GMwxjqWYJyuXuZiG+VDd+35L6vr3mxCLVB2+KYQTNHFWLpKMXGYLIiyBqRduZkkf
	 ZaNJfsUfOCkaabfVM8/J1A1ymfg3pg+qwRSMVWVyQyw2ChANUZwJ0SkDJB2WRbwsuK6H2
	 6JjWWlSnx8hI3kRzCFOnabtoJ0lt4weT2V2xvgosIlHGHFkr7wwws+blZjxm8KSZ5SP/X
	 xXFsommPinJGr3IQ0vNhwLqwKWPVMCJZsjkU9NwgaWNpq26nLyo26llMQsZRd30aH0JHp
	 nyw56y/gd0Mrmmp78p56KaLwHI9y/sAMPwQnNAzdESf4mwGcSKorTxng6yYKvJig0WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870195;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cclEx4si23CX1nwMEXQKiucm6uLUA1h8pynwSfQ2AxI=;
	b=zVnvfRk5U1wQnE0bXEJ/FCnWB/PdNpwmQsVP0yNQ+awHa0LZ/Lpm+h7Wq+KfRzCMXtz4
	 Z7mEg0lTCLMZT9N3V8jUevElGDXTfqhnUieqBpye8Uyd3YxzngwsLjfdYC6LgfZ7eTqRa
	 G03p3AEIAtck/MVs71UqwAZNYGBEvV4DkM6kAYldeOX17t4IJKGSSs8VWuU7dAtt3V87s
	 A4MSf4Oy64wHy1iFNiSWmyE/ij6hfCFD/16Ne9JEaS4QCxCs6JbDr+Q/QJMgzqe+4yo5r
	 TgKzEsgs2C0Wug5ME3n84PliA6Kt4P7uw/W5KRqKPxsih8NXN/+zO1u/ju8PhpbfgJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ppuZi/Fr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0A0606A31A;
	Mon, 21 Dec 2026 16:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ppuZi/Fr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B18831F000D9;
	Mon, 21 Dec 2026 16:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870195;
	bh=cclEx4si23CX1nwMEXQKiucm6uLUA1h8pynwSfQ2AxI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ppuZi/FrzmgA9Ihdk1HQlFxe6NBa7LSm+q5drcI5ApVCGUikUJRtnz7HxbMFLsH5F
	 g+d6eAYG/H/z3Is3vfuV7U+CygzYUmDf2uKi8JIFzwe2fPBHFNw+KMLWCvXZhQRyMh
	 tQ+U0WF4XA3mOZtGWhh90H49+hMpwIPpvtGyensc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 322/336] mptcp: remove MPC && MPJ check
Date: Mon, 21 Dec 2026 16:54:23 +0100
Message-ID: <20261221155110.871843346@linuxfoundation.org>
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

From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>

[ Upstream commit 900e6d80548e69be7ffd358122790fbaa458a9b4 ]

After the parent commit ("mptcp: avoid combining some incoming
suboptions"), the parsing step no longer allow to have both the
MP_CAPABLE and MP_JOIN suboptions set together.

These chunks are now unreachable, these checks can then be removed.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20260803-net-mptcp-misc-fixes-7-2-rc6-v2-3-b8f496d71664@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 7655122a008a ("mptcp: drop non-MP_JOIN cookie ACKs on PM listeners")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/subflow.c |    5 -----
 1 file changed, 5 deletions(-)

--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -212,8 +212,6 @@ static int subflow_check_req(struct requ
 
 		if (unlikely(listener->pm_listener))
 			return subflow_reset_req_endp(req, skb);
-		if (opt_mp_join)
-			return 0;
 	} else if (opt_mp_join) {
 		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINSYNRX);
 
@@ -315,9 +313,6 @@ int mptcp_subflow_init_cookie_req(struct
 
 	opt_mp_capable = !!(mp_opt.suboptions & OPTION_MPTCP_MPC_ACK);
 	opt_mp_join = !!(mp_opt.suboptions & OPTION_MPTCP_MPJ_ACK);
-	if (opt_mp_capable && opt_mp_join)
-		return -EINVAL;
-
 	if (opt_mp_capable && listener->request_mptcp) {
 		if (mp_opt.sndr_key == 0)
 			return -EINVAL;


