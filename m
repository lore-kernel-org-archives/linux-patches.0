Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436298;
	b=gGUeXYaEe5raO675XrJXk0qYwRpxbg3lT6EMKaH5xRj0RJAc6FAfEpJhFKOQ31LVsP9f
	 /r6a/aSNofaI1MMiZFL64bbS2POkoXOenCQyqNL5OwyllgJtO3g3i9rTrfOGXnZdYQNYi
	 FBXWWnLU+9+NUQa8WP6ICoqSCtu65U90hor3V6qm6X6bN+pgpFwix2oXy1BaZuQVKPXnD
	 dN93LpqdIPP+DZSOXF39/jKItej6tZ07iuOSlUifCCrTH5nHLSwA18EnJvQfZlXf30ii1
	 oudthC6cF8qEuJpcfyopcXdYd3SIbeotgqMJOtQhb7cXFIBbvqj/47vBuXx8yxdByBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436298;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x0e63q0fEq2WzdsRZ01geQcn/TxvaWsw6t27tqWr6LU=;
	b=NRvEeDRSyugisqQdy+h2NMhlSwJoeqWCO8QHXeVo0IwukKcp5HV4MfCFcXjMZ1U19OYo
	 Yd7uSD+jmVbBo72SxF5EmMmXic/ETBG6J5MzjYgpH1zJQJvq5axa6tYIzb7pQ2+ZSxZ5G
	 N59l87kbW0aeUaSVsiHyrjDt68op5NcSb+JoYAlhPodKtDkez2bMXgfMXj8FTaWsWLIzy
	 WIHypNojO5w7hfixPub5bWmgJ2B8LizIHaVpzfEh20jzXQ+3BCDr485WhrSNRdmlrA7DR
	 ZAHm8+YH/HYXQl5lK6PY3KIL7TxKaoGpwU8CysZmNCtN6VG3NfIwMIpzKCiSVI4x0GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jr2stAcY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB32A606A31D;
	Wed, 16 Dec 2026 15:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jr2stAcY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CE6E1F00936;
	Wed, 16 Dec 2026 15:51:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436298;
	bh=x0e63q0fEq2WzdsRZ01geQcn/TxvaWsw6t27tqWr6LU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jr2stAcYezvDK+PaLwkOgKxop34iKQ8fU2qkDY/yMJkSjNcmBxzeJCQE0XzZxZZDj
	 St4qq0tkSNDMTeCVaWg1MCbKn7Mihbl7HqGFCIGJeCXHlesEDQX5OBXYC7eopiP50y
	 jpFfbQTmTT5t9eIUGv/oeghBwH75Xpe1VFBl+w0k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yiming Qian <yimingqian591@gmail.com>,
	Geliang Tang <geliang@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 1006/1124] mptcp: pm: kernel: c-flag: keep local_addr_used in sync
Date: Wed, 16 Dec 2026 15:52:27 +0100
Message-ID: <20261216145407.973573433@linuxfoundation.org>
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

From: Matthieu Baerts (NGI0) <matttbe@kernel.org>

commit 0311dc00b4c1c69373b2051cdf952821e1e16af9 upstream.

The ID was marked as used before incrementing local_addr_used counter
when the families were not matching.

Marking endpoints as used while they are not can have an impact on the
local_addr_used counter when endpoints not linked to the initial subflow
are removed -- CAP_NET_ADMIN is required -- and active connections have
such badly marked endpoints. In this case, the local counter will be
decremented while it shouldn't. If the counter was already at 0, this
warning will be emitted:

  WARNING: net/mptcp/pm_kernel.c:1080 at __mark_subflow_endp_available+0x46/0x50, CPU#0: a.out/149
  RIP: 0010:__mark_subflow_endp_available (net/mptcp/pm_kernel.c:1080 (discriminator 2) net/mptcp/pm_kernel.c:1076 (discriminator 2))
  Call Trace:
   mptcp_pm_nl_del_addr_doit (net/mptcp/pm_kernel.c:1112 net/mptcp/pm_kernel.c:1227)
   genl_family_rcv_msg_doit (net/netlink/genetlink.c:1114)

The fix is easy: increment local_addr_used similar to what is done in
mptcp_pm_create_subflow_or_signal_addr() for the non C-flag case.

Fixes: 4b1ff850e0c1 ("mptcp: pm: in-kernel: usable client side with C-flag")
Cc: stable@vger.kernel.org
Reported-by: Yiming Qian <yimingqian591@gmail.com>
Closes: https://lore.kernel.org/20261006114409.117190-1-yimingqian591@gmail.com
Reviewed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261202-net-mptcp-misc-fixes-7-4-rc7-v1-1-9f03efcb1a17@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/pm_kernel.c |    8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -584,13 +584,15 @@ fill_local_addresses_vec_c_flag(struct m
 
 		__clear_bit(local->addr.id, msk->pm.id_avail_bitmap);
 
-		if (!mptcp_pm_addr_families_match(sk, &local->addr, remote))
-			continue;
-
 		if (local->addr.id == msk->mpc_endpoint_id)
 			continue;
 
+		/* Increment before checking families, similar to non C-flag */
 		msk->pm.local_addr_used++;
+
+		if (!mptcp_pm_addr_families_match(sk, &local->addr, remote))
+			continue;
+
 		msk->pm.extra_subflows++;
 		i++;
 


