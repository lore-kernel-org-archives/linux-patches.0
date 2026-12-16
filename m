Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439958;
	b=gYEF3JMwji4eO5ZlsV7igoQclD+dBNLzd6Dw4XEW2xQWdEzi9rAVOfx0E/suSXMCf5mk
	 jRMDVaMNAFdZe6l98NSAcZAQNeHj9W6n1MffdrPgIiXHpxw+iawJn48vslrFtBvUMO73T
	 aEuGreGn/AMAdYL/I78AD2RnL3Xl9Ia1RgHds0Nsz5DzIB4OGbJFJ3FRPaUXvCA6Al1kX
	 UNmlCgfKwPVfrNZXqoS8bi3u6EVLL+fICRgylh0g0YQ8y4oOrtUhZhXnsevpOl/dH6nQS
	 tjJjEB2eVl3jIo+ydXyONJQiLRnIrPqtu7x4FZtZJwgf27j0OtrOb1Ox3YyiWVCuB+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439958;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NRzLwXCwounKqkG6vGObkxH1B5sK1+mvNlrlD8616BI=;
	b=EX1kGMtiJiwm4wEUaXkOZt5BCbAKd+nWR7CTk9m0rhFuZygYZdjco14z0w6JTS/ZabP3
	 elBwZJZb+YO6BD7jmm5f0YvZ+dpPtvS7IO4SQ5/m6/fAcviovTFvDYI9c8OjvTtfjAnzL
	 Sq3hctbx03YZt7k2wMuNPnwXUQUoGXk8mr9+ZlyEGwhqG1ysKzIRqADEcD/kFhnPV6GOz
	 kyq0rocAENXAt6No0UNIkOmnt2lRR5p+xUZEA5ilLdfOgqX+gmHR4M+yYu1lD9lYy0MS0
	 SSJBzeHPKCoj/BU2/7MYYQgMnmyFuaA3EYLU9cmU1ZZCf2MjKHAM27LZk1IzTGS4rGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=koIswipI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D0D606A31D;
	Wed, 16 Dec 2026 16:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=koIswipI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 929241F00936;
	Wed, 16 Dec 2026 16:52:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439958;
	bh=NRzLwXCwounKqkG6vGObkxH1B5sK1+mvNlrlD8616BI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=koIswipIyiyo0WDACct6K7CGnIQ9CQA62v4gTPDZ4Z3x3QamX7K/Dn7VdZV+AjChh
	 /oNPg2xK1VO46jY24veOxsFCoScpzUntMikqRweCFXP09AnxoKODhfymw44K+HnH9B
	 08trDEyNLiUsM0utSbloKAHVQhLt+P0UhRNDx+cc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yiming Qian <yimingqian591@gmail.com>,
	Geliang Tang <geliang@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 844/986] mptcp: pm: kernel: c-flag: keep local_addr_used in sync
Date: Wed, 16 Dec 2026 15:51:43 +0100
Message-ID: <20261216145349.156896775@linuxfoundation.org>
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
@@ -565,13 +565,15 @@ fill_local_addresses_vec_c_flag(struct m
 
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
 


