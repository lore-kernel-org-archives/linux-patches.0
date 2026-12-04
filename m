Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389630;
	b=cceyYPWjDGxvhp7540Byw1UuabI1Y6LyIRL4ypYCTgJtl10TxbMl5cJM1YvNPuOdgYzY
	 +4/IrjN0S81zC3ulxewgRTsvYHq0GN+NgiPpvdRfioJ6iorCu9/9xo2DUDpow9Gk0DFky
	 Z1jtf4b6eBrc9IL/bYdIwnf3xfWbwOkJxw8tgEPrMBeafaBa5Yltb1spUF2hYxrvxgWRi
	 ZYC61Mml9ePMyLFBtQ3mKkxrW2G1Yqxsr/05G3h4Kt46sRu5dVp689kwSgn5ZqEmzCwY1
	 ynJnAY5AG0BifqkMBtrTJUZA7/fsnoEa9i//XG0XXEPJ+RhOrYI9mWX7csauoMXZ34g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389630;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3t+DI6Rf0w1kxxU00x4P0YSWTvvx+m00BKKA5cYvkus=;
	b=Rasv/LkSgxyymsmNbZzPPfoKeXGbuYCw92+7dyYWVnhPvJ0RgwNEp/RTijq/GPFy/TKF
	 4EJippb/n7hkfh4HOSbqaGkM/92scChfm2Qs+y1kXm73PyxhYLXSGodPBmu9f3kTQc6XQ
	 vsqvBC0NcmUm4C2XGDIJd4FgDoUBC4eyc11ALt4F0JSAKvuFnXkO6Gpnxa8QUUr6J5I+K
	 O/bCCqpkF59NC7oC1CQbBQ/ObX/NoSlFIBbwJVVc/JDTahiHABBs3bNx75eNzEcPcm6Jt
	 i+IaEc0QKpEU+TWtPE48faepfP/yD3MTH6FQF69zbjqU4Bl4r7gr0zZJhuVhnC0tfwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z3xn8n7d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CD9606A32C;
	Fri,  4 Dec 2026 13:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z3xn8n7d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10CA61F0092C;
	Fri,  4 Dec 2026 13:07:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389629;
	bh=3t+DI6Rf0w1kxxU00x4P0YSWTvvx+m00BKKA5cYvkus=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z3xn8n7dkesOypsZIoFB2QK6hV0Ap1NxWIHqc7lrfynMPwHuyDUD/LV7lQNWMW1dj
	 YU7D6n8CUwNc+maGa2/3Wg7tqQywGnIVazkYvGlyLL/u0QTbQR08vRqsfAw/pm1Ldz
	 gtDdq7bR+xfJVSpPssULMOLgdl9Kd+sp2q/9n3KE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Praneeth Balasubramanian <praneeth@ucsb.edu>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.1 1016/1059] scsi: target: iscsi: Check for existing sessions only after authentication
Date: Fri,  4 Dec 2026 19:09:07 +0900
Message-ID: <20261204100710.295595907@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Praneeth Balasubramanian <praneeth@ucsb.edu>

commit 48d3b732e5ad3fffe74e033d9a3cf47ebaa314b0 upstream.

In the operational-negotiation path (CSG=1), iscsi_target_handle_csg_one()
calls iscsi_target_check_for_existing_instances() before
iscsi_conn_authenticated(). An initiator can therefore send a first Login
PDU with CSG=1, TSIH=0 and no CHAP exchange, carrying the InitiatorName and
ISID of an existing session. The target reinstates that session, which
tears down the legitimate initiator's connection. Only afterwards does it
reject the login with AUTH_FAILED.

iscsi_check_for_session_reinstatement() matches on ISID, InitiatorName and
SessionType only. The InitiatorName is not secret, and open-iscsi ISIDs are
a fixed OUI followed by a small session counter. A remote peer with no
credentials can thus repeatedly disconnect a CHAP-authenticated session and
keep its I/O failing.

The comment above iscsi_target_check_for_existing_instances() already
states the intended invariant:

  NOTE: We check for existing sessions or connections AFTER the initiator
  has been successfully authenticated in order to protect against faked
  ISID/TSIH combinations.

The security-negotiation path (CSG=0) honours this, calling the check only
once authentication completes. Move the CSG=1 call below the authentication
check so both paths behave the same. When authentication is not required,
iscsi_conn_authenticated() returns true and behaviour is unchanged.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneeth@ucsb.edu>
Link: https://patch.msgid.link/20261029205456.1211532-1-praneethb2002@gmail.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/target/iscsi/iscsi_target_nego.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/drivers/target/iscsi/iscsi_target_nego.c
+++ b/drivers/target/iscsi/iscsi_target_nego.c
@@ -988,9 +988,6 @@ static int iscsi_target_handle_csg_one(s
 		if (iscsi_target_check_first_request(conn, login) < 0)
 			return -1;
 
-	if (iscsi_target_check_for_existing_instances(conn, login) < 0)
-		return -1;
-
 	ret = iscsi_encode_text_output(
 			PHASE_OPERATIONAL|PHASE_DECLARATIVE,
 			SENDER_TARGET,
@@ -1014,6 +1011,9 @@ static int iscsi_target_handle_csg_one(s
 		return -1;
 	}
 
+	if (iscsi_target_check_for_existing_instances(conn, login) < 0)
+		return -1;
+
 	if (!iscsi_check_negotiated_keys(conn->param_list))
 		if ((login_req->flags & ISCSI_FLAG_LOGIN_NEXT_STAGE3) &&
 		    (login_req->flags & ISCSI_FLAG_LOGIN_TRANSIT))


