Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386924;
	b=eqUmCMsW1MeR7Ciw7V8mxaj1sBEO01XixRkVQxE/BdHet5cHour9fn9Kl1+Cll7YeTJB
	 jl5SQgidSp3o+/81K35I3me8whMlHc/oZT6wvVVX8CZ6v5J7TKXYKov9QM1/bE6hyUIxh
	 hYnp090r5fPR1Wb/SLylUKVl+cdi6KcF3LGNCqXUeY0ud64loBrAtzGr+q4FaSU0tQycx
	 E/4zWbX2jXt8QdOVWKzv2hBk0MGgcvRj7DmHRkX2QnkJzefMAE8Coe4tTzoXdNkkWSD8K
	 9JSIe0FsuoqekQrBkKeDwMjzXgvPW7VD9V6gd7xLuarlHtWxcSM1j6banG3xfLBl0eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386924;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IoD6X1QlJWy/CfgyzEFeJ0F0yUQikTDK0bjgSVEZqi4=;
	b=doJnBGsNRbS7HJLv8rWUQKwERmO+dxZvY96nGY6NOWfpWzKlgGJr/qGVTNmRnDaNe2I8
	 l94UQwmriTfnSwi3nA3bnaJlEwHtUhsFiCipWN3XYt8lLRInAFjgINOx8Y3EognyD61/T
	 g2aXtHrF9S/hFtLyXgGuWPHSvJ5yFapbZy/F6Ezf2PUUjGuWdTQpgssqWaEC+cXQ6wn7w
	 RRMrhNpgrco8fkppgIUaR4WqZleROXaljNpTdxs2PDi4P4njsrnY3kjuVaBkOy2INHcnI
	 d2dJdRAEYz+BhKq7HPjfaUZbeHYLsFGBhrktMEtFRu2/AyqChlBHilZ/nhGjqeWtsWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tDxJlrY7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A83606A338;
	Fri,  4 Dec 2026 12:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tDxJlrY7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46D6B1F00A06;
	Fri,  4 Dec 2026 12:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386923;
	bh=IoD6X1QlJWy/CfgyzEFeJ0F0yUQikTDK0bjgSVEZqi4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tDxJlrY7xeXSTQQ3cTnUP8uKomQTpOOkssHmsGNbBKJ3aPeXXWoc/CL5OsMOKjwwZ
	 GfwL21nMIRae8xw5yKpsVYDpc3Fh71p8cqpLiPNT+dO+SNgfSUwjZ8sFwZX3JBE0qc
	 gUmUxEGeuoS88bcnN7o/avxfrgxDvY2WqjXAcjkU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nathan Chancellor <nathan@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 1159/1167] mptcp: Avoid unsequenced accesses to jiffies in mptcp_reset_tout_timer()
Date: Fri,  4 Dec 2026 19:09:46 +0900
Message-ID: <20261204100732.378805464@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Nathan Chancellor <nathan@kernel.org>

commit 728a2abd15a767f662a44030931ea7b2959b4e88 upstream.

After a recent improvement in clang to warn on unsequenced accesses to
volatile variables [1], an instance appears in mptcp_reset_tout_timer(),
which can break the build with CONFIG_WERROR=y / W=e:

  net/mptcp/protocol.c:3044:20: error: unsequenced accesses to volatile qualified 'jiffies' [-Werror,-Wunsequenced]
   3044 |                         tcp_jiffies32 + jiffies + mptcp_close_timeout(sk);
        |                         ~~~~~~~~~~~~~   ^

Per C11 5.1.2.3.2, accessing a volatile object is a side effect. Per C11
6.5.2, unsequenced side effects on the same scalar object are undefined
behavior. Per C11 6.5.3, unless otherwise specified, side effects and
value computations of subexpressions are unsequenced within expressions.

Add an explicit sequence point by splitting the addition expression in
half, eliminating the undefined behavior and clearing up the warning.

Cc: stable@vger.kernel.org
Fixes: 76a13b315709 ("mptcp: invoke MP_FAIL response when needed")
Closes: https://github.com/ClangBuiltLinux/linux/issues/2193
Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74750637fc82dfcc423 [1]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261114-mptcp-wunsequenced-v1-1-707a73a6c172@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[nathan: Fix conflict in older trees]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/protocol.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index d2ffd3b46de2e..f742c89eab884 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2803,7 +2803,8 @@ void mptcp_reset_tout_timer(struct mptcp_sock *msk, unsigned long fail_tout)
 		return;
 
 	close_timeout = (unsigned long)inet_csk(sk)->icsk_mtup.probe_timestamp -
-			tcp_jiffies32 + jiffies + TCP_TIMEWAIT_LEN;
+			tcp_jiffies32;
+	close_timeout += jiffies + TCP_TIMEWAIT_LEN;
 
 	/* the close timeout takes precedence on the fail one, and here at least one of
 	 * them is active
-- 
2.53.0



