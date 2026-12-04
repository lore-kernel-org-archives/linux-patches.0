Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385250;
	b=3F7r+X8aBlpemtpZpE0UuZa1voGRnyyENg+FnbDlxT/v0gE7umP2KPLgUhYex905MlYL
	 i7pAdP+LrPfKqrGeJ8/mH4mu1yh0QjvtxK5SbjtfpuBuhQzofVTyY7SNVaH+4a5Thx8Jw
	 0O4L8Cu3Hry9R3684MgKtNA5gjowdz1YrfLuKVoK4HJ+TR6+hy+vqO+5V7WK0/eGQySJw
	 b02hvngDpHy6QRRSmE2GmwGMpGLoDZhm1dRUPY7gTxVGbtM721ZzC6v/VJRa+6vySmldY
	 a2mcXPiO2H8EX2CACWMZKSykfvHEcEcnDNKyZ0WbDDGsQ9M3V2zJIxdNQSgze813E9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385250;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kXxM0EV9bD9optQqwFH+dRbcvmtnRhoBZEPSMd+Ttsw=;
	b=QpIp3+fTfPZjgzxIfeLsQiP8UWERkyySPtGMsF0OKqsDVP9OWKLzrw/C9tzO8hMD9wXI
	 JBUkDrc8yxwFsYCsBUR6/OqFlEG5BrH7egNZHG8+dg7a4V/IBGCX9s9ib18f6JtyiilU0
	 AlUCSl6ob1WAq0A3xnwZu+W192IYda0YLavMZHfmcatlIvWcosRIIQL0qFAyrqWgDvIgt
	 M9XRuwrPnjgloPP+lktkbrAYAlRDj3JoE27Tatosk0X9fqZ4E2+hXYEvGrqS6knBVM25X
	 FcNhdzWQnZbw4Yd/EmlpPtCBGM2+65JvwXSY5yRdNdnF5eIP0T15pDLI2OBajOMYQOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FtmS4Fhj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F82606A335;
	Fri,  4 Dec 2026 11:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FtmS4Fhj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFE8A1F000CE;
	Fri,  4 Dec 2026 11:54:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385249;
	bh=kXxM0EV9bD9optQqwFH+dRbcvmtnRhoBZEPSMd+Ttsw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FtmS4FhjNrIdbMS3/iUp2ktvBFOCsJonAKaUzuGBXlDwzfI6dmJKM8h3+w7ZLEQg+
	 pqT/njJ3/RJPz+9LmvZcw8Q95n8yfO9JKtbibcdAl09+mubQnc6sPeQj76iNRfIrjf
	 R3L/529aqHh73fHx8CIP7e3oOdHnnlZGO31feVJ8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	John Johansen <john.johansen@canonical.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0479/1167] apparmor: fix check SCTP bind, and connect permission checks
Date: Fri,  4 Dec 2026 18:58:26 +0900
Message-ID: <20261204100714.536790641@linuxfoundation.org>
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

From: John Johansen <john.johansen@canonical.com>

[ Upstream commit 7a82f9a06459ff1c37b5e97b204430442cc076e3 ]

SCTP mediation of bind is not being checked correctly because bind
permission needs to be checked in the sctp_bind_connect() hook.

Require for bind permissions when CTP_SET_PEER_PRIMARY_ADDR, and
SCTP_SOCKOPT_BINDX_ADD are asked for.

The peer initialized ASCONF cases (SCTP_PARAM_ADD_IP and
SCTP_PARAM_SET_PRIMARY) are processed in softirq context and are not
mediated atm. SCTP_PRIMATEY_ADDR, and SCTP_SET_PEER_PRIMARY_ADDR only
select among address already in the association.

Fixes: 56974a6fcfef ("apparmor: add base infastructure for socket mediation")
Signed-off-by: John Johansen <john.johansen@canonical.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 security/apparmor/lsm.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index d58250b56364c..e5fc437e01499 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -969,6 +969,11 @@ static int apparmor_sctp_bind_connect(struct sock *sk, int optname,
 				      struct sockaddr *address, int addrlen)
 {
 	switch (optname) {
+	/* Bind checks */
+	case SCTP_SET_PEER_PRIMARY_ADDR:
+	case SCTP_SOCKOPT_BINDX_ADD:
+		return aa_sk_perm(OP_BIND, AA_MAY_BIND, sk);
+	/* Connect checks */
 	case SCTP_SOCKOPT_CONNECTX:
 	case SCTP_SENDMSG_CONNECT:
 		return aa_sk_perm(OP_CONNECT, AA_MAY_CONNECT, sk);
-- 
2.53.0



