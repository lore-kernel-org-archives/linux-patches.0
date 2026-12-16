Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445532;
	b=I1OxcHdL2XatfXARNlY+BOOObROUG3NjHvlpwKKLxLDOIRMLKn+XAPtjRvyqMn0dXcXD
	 s7zXqLfrD93ddsTtHXokTthQLRfUiFgEvLvKkinyGX0V1U5DNY2SB1DBPdyiQSBuroG7L
	 Hq7YYjzcBSKcVaWO2Yd1ZOl6BvXai/WRnPIukXJ9bCdyECWLtabSE+gVbh51p7vSEQQw+
	 /Qjfvus531Ci28iGGw12gof6UP9uvuNVdhgk9xYwlR8l066xb+oVS/yei2MXJ6ECf++bj
	 y2NWpMXjNrYDnaNNttnSczlTOEdWrSeyVnhc+ThmA4P/ETDj0SYO+DlRA1B7pQSKHiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445532;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TZXoQaXKMsNe6HJOkci4Rmhq0Ha+C3namlfRzmj8IjA=;
	b=EwymxQ0N1y2OS26thca8UqYH+BiLzrKp4xmRupUBkHm8QNaQBqB0kbhvUsZnzQNUMWw8
	 EcV5xG1NRwVLzbKcHhqPegQ9BO9xR3kXLBLhdplACESN7EhW+xi99ARomqGsqGUzUlooo
	 OBctAEIga79RBnHwYHNZITQw4A/6hBBCFwOovcV/B3ShMQuH/8lULKSTbNeXrktvRaIZp
	 KqlYoRyENGBPOXcTfwA2u7u1H05jP5lwnkOdcMQC06TVA7FJHUcDYR5qrRDeA4e1Z/QDM
	 6vhgsNvQE/KKxDejrqRlt7Hh36xi14XwLSEuefatCTwV2SYUQ5o/nApOKSNRDScyH5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OfuKEvFz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7303E606A31D;
	Wed, 16 Dec 2026 18:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OfuKEvFz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C42B51F00936;
	Wed, 16 Dec 2026 18:25:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445532;
	bh=TZXoQaXKMsNe6HJOkci4Rmhq0Ha+C3namlfRzmj8IjA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OfuKEvFzElcWETk1hlTnrKAZAebUp7RzHzoOAfrPmIXFLFW39lxKLTTYa86p9f0eR
	 xN295TKTAtusiIWetbS8gzrW+f+eFBW65d2ajdnkbGrReKFe9U1/jKQAIUlJIWOhCU
	 HB/glAPEVVFmy3ThoBGIaiKivuwZ6ltlhHkguFUs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	TencentOS Corvus AI <corvus@tencent.com>,
	Lin Jiapeng <jiapenglin@tencent.com>,
	Xin Long <lucien.xin@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.1 455/540] sctp: preserve the peer transport during INIT error cleanup
Date: Wed, 16 Dec 2026 15:51:52 +0100
Message-ID: <20261216145258.857119138@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -2553,10 +2553,14 @@ int sctp_process_init(struct sctp_associ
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
 


