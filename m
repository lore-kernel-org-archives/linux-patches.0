Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915362;
	b=xOawPdGLy9Cqkk+XD86PFckxn20UQ2kT05TKMPa/ohoBevxZvKhejMTYhA28huzsHli0
	 QzZ8u1kvcZ3HsepTL8FReOqsvKPZaztE5paPA231tebM5EzcAXch9OWR1F6dxG6ju/2nb
	 AnMclipV1+yMPYq3661nwWeYSAMzB+aH2Pac4X7T0d/WErxOGBoxnQFpqgRVMDakMnUfi
	 1QDwvv/L6uOTCchmuHxU+ZHaM5WMpXZolEIEqXQaJoOmSKlXjRdWD+EkUJ9xNiUanqatz
	 eGknZuIE1b3FhTvadtLBXg9OjBfXr+lPwAm3oqDPVpl+cFIKdVI52S76G38ittPz3/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915362;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WZUiYFHEiSiflQAmXZ1BULPeVL6anI1/oKnbqGLUIh8=;
	b=Vkj/wq3DVyapc79uZelNxVDZd56cg9sJEboDSmQFOdAUpWDkGWKBL3CsnZ/dlRDEDLhp
	 +NqF4ubyQUEvBYKsyk210kF3X3Nq92DidtOgzwjpS/WEiePmgBJmy0YxlwExBP7HFlR6w
	 x0JV+ZfDFC9z3f1WlSNw/pMk4JHKTeF6B3ejdV//AYGcYY3d+Gce1M5Gx2r6Qbg3zr0GH
	 H2eSG3KRSWam7T5X3bRQNoxIc6nf2ebJ30f+zq6MtePL/xNdtwS68/P2X0zwUuuubh4Xo
	 MEq1gH1rLB86bs2BTYdwc8/j8ez0g9ra/MB2Jvj/Qd6athxVpUMZtofLxbQ4UCWYCgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M1wCTQwm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13AE4606A31D;
	Thu, 10 Dec 2026 15:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M1wCTQwm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63E021F00936;
	Thu, 10 Dec 2026 15:09:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915361;
	bh=WZUiYFHEiSiflQAmXZ1BULPeVL6anI1/oKnbqGLUIh8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M1wCTQwm4PLWzBW9MNnrdByZVsNFpB9GE/qv6FbbNeePqC2UhbCNoxElOoUDZxoY7
	 7m8/D8kfP9/yfpwvr5VUXAoe5kVgBwPE5Jj3gxlAaOEBO5w/uUZl5nURcZkxRyQTXL
	 hg2OwkIbJQEMvmVgt0plVXVLzeTZD22nMN/8b6HA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.12 559/592] mptcp: use sk instead of casting msk in check_fully_established()
Date: Thu, 10 Dec 2026 14:40:30 +0100
Message-ID: <20261210134046.328878875@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Matthieu Baerts (NGI0) <matttbe@kernel.org>

commit bb6081907c60fd49c56715bd231ac2d92f62967d upstream.

The MPTCP socket is cast to a struct sock in check_fully_established(),
to take its data lock. The next commits need it more, to push the
pending data.

Add a local 'sk' variable instead of casting msk each time: no
functional change.

The 'Fixes' tag here below is the same as the one from the next
commits: this patch is needed to fix the issues introduced by this
commit ID.

Fixes: 36b122baf6a8 ("mptcp: add subflow_v(4,6)_send_synack()")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261116-net-mptcp-misc-fixes-7-4-rc4-v1-3-bf7656de653e@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/options.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -999,6 +999,8 @@ static bool check_fully_established(stru
 				    struct sk_buff *skb,
 				    struct mptcp_options_received *mp_opt)
 {
+	struct sock *sk = (struct sock *)msk;
+
 	/* here we can process OoO, in-window pkts, only in-sequence 4th ack
 	 * will make the subflow fully established
 	 */
@@ -1061,9 +1063,9 @@ set_fully_established:
 	if (mp_opt->deny_join_id0)
 		WRITE_ONCE(msk->pm.remote_deny_join_id0, true);
 
-	mptcp_data_lock((struct sock *)msk);
+	mptcp_data_lock(sk);
 	__mptcp_subflow_fully_established(msk, subflow, mp_opt);
-	mptcp_data_unlock((struct sock *)msk);
+	mptcp_data_unlock(sk);
 
 check_notify:
 	/* if the subflow is not already linked into the conn_list, we can't


