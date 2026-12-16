Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439404;
	b=0/Fdmlwbgxe8iJIkFH+nyKvBAeksuSUG5vVDG5u4TBa+9E05IcEKmhDW++a1Rq3S2LGR
	 4YengGw1GLFZ45ymAO6Mp6gxvA+bIojPmWuI6ngcPtYheGK26KVICykHD+Qs/0TTycL3K
	 3YNEyali1gGMdaLe1xDm5PkHuMIa3z5JC7NxiPoTPruy8C2oWQ7Bv7EVGS/i89/cT0fkP
	 pDuktmE6BN7sLzKjFBkxyh/bnnoimWrR53KaVoMZ3ZhEpLbwYGERJgobRGeBSkUOw5BxU
	 9waNrDIsH3Kpx3vbYRmAjGQ6yRq3dCEG9c+Zdb0FFXOrbRCFkEXSkkQIto0Ety9E0bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439404;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h1uDo1YAmS+pkirT3i+tc7Z1AgXAvT/pumyh8n/IK9M=;
	b=V1uddeiAEXIun1btE1ACWDykY14ViZJ8LfJpfaAJ4DRJ1Ni703Qke0q+S3jcdwPZHK0T
	 SRgVtOmjnTFAtfLFRwEbqxJ+JZgT0AAzUrBOfV4DZeCQLfd9eGmf4Tq9qnUMAbVd6jlsP
	 bBg3GdSpahKxKcU94OAOkRuhm/wKQB3EzFQSrMc07d/+YddStqlO4AjmO7QTmbzZ1/9UH
	 xDFIMMCmSRbS8Bm4Dv344hgNsbRijffQyv1EapHK1YfKY6bYtBQnjDBn18PWg1eVJD9d5
	 DiNpWvsBm7R5dfxzGqrZTPTqo3puAtWhIG+vgoQYeMNh1uOrN+IvenWt33J9N51AUrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vo4AR6YV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0451A606A31D;
	Wed, 16 Dec 2026 16:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vo4AR6YV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58D0C1F00936;
	Wed, 16 Dec 2026 16:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439403;
	bh=h1uDo1YAmS+pkirT3i+tc7Z1AgXAvT/pumyh8n/IK9M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vo4AR6YV5TeVzDkG1J3kNYicteDYbwuVeFrTo9nPtA7xpzG112xDjvNde8gCIwiXM
	 AxfB8vQ76LLJXfkCaDuTz1ypx6OpAXrs5S+iXkJwA1NID1C8k5zCnt6Pr4/ahkfX5w
	 ddAickJq7uzrlmcpZ/9TfgwWu9q1p0owUUZ8YAzQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	TencentOS Corvus AI <corvus@tencent.com>,
	Lin Jiapeng <jiapenglin@tencent.com>,
	Xin Long <lucien.xin@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 686/986] sctp: preserve the peer transport during INIT error cleanup
Date: Wed, 16 Dec 2026 15:49:05 +0100
Message-ID: <20261216145345.350463613@linuxfoundation.org>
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

From: Lin Jiapeng <jiapenglin@tencent.com>

commit df41f9ba1ab171d598044a353b96e5f8dfceb988 upstream.

sctp_process_init() removes non-ACTIVE peer transports when INIT processing
fails. The transport matching peer_addr may itself be UNCONFIRMED, because
sctp_assoc_add_peer() only promotes an existing UNKNOWN transport to
ACTIVE.

If no ACTIVE transport remains, the cleanup can remove the last transport.
sctp_assoc_rm_peer() then interprets the empty list head as a transport and
passes the invalid replacement to sctp_assoc_set_primary(). KASAN reports a
null-ptr-deref in sctp_ulpevent_notify_peer_addr_change() through
sctp_assoc_rm_peer() and sctp_process_init().

Keep the transport matching peer_addr while removing the other non-ACTIVE
transports. This preserves a valid replacement path without retaining an
arbitrary UNCONFIRMED address from failed INIT processing. On a live
COOKIE_WAIT association, T1-init remains armed and can continue using the
retained transport until association teardown. Successful INIT processing
is unchanged.

Fixes: add52379dde2 ("sctp: Fix oops when INIT-ACK indicates that peer doesn't support AUTH")
Cc: stable@vger.kernel.org
Reported-by: TencentOS Corvus AI <corvus@tencent.com>
Link: https://lore.kernel.org/netdev/20261112092114.12458-1-ljp1205831794@gmail.com/
Signed-off-by: Lin Jiapeng <jiapenglin@tencent.com>
Acked-by: Xin Long <lucien.xin@gmail.com>
Link: https://patch.msgid.link/20261124022107.32283-1-ljp1205831794@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/sctp/sm_make_chunk.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/net/sctp/sm_make_chunk.c
+++ b/net/sctp/sm_make_chunk.c
@@ -2525,10 +2525,14 @@ int sctp_process_init(struct sctp_associ
 	return 1;
 
 clean_up:
-	/* Release the transport structures. */
+	/*
+	 * Release non-ACTIVE transports except the one for peer_addr.
+	 * Keep it so sctp_assoc_rm_peer() always has a replacement path.
+	 */
 	list_for_each_safe(pos, temp, &asoc->peer.transport_addr_list) {
 		transport = list_entry(pos, struct sctp_transport, transports);
-		if (transport->state != SCTP_ACTIVE)
+		if (transport->state != SCTP_ACTIVE &&
+		    !sctp_cmp_addr_exact(&transport->ipaddr, peer_addr))
 			sctp_assoc_rm_peer(asoc, transport);
 	}
 


