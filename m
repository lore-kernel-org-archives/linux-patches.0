Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435760;
	b=VMOseLg141eTZ5vjLaBD6/2BoXitgd0GY8JKhrP66+qqCC96FkyFzhkTN6Fkstb6rkLi
	 tQ32pt4nUvHzpAMcQ26ISCGoyKvukzlcT6h3B1oIih+5IKAF8SI/0Nya+oPRxiZNe5+J7
	 oLEoV3vIcSKtlgVQSjWXFcUxu57qajd4J3HPbjvoYYyEunAOT+UyjuiW24hrzeX4+K7+4
	 AOoFvxDZLLiqIlYALSIBuGRpp+E8HBYvXms4rURUnudBbWmaC4khHLpg6E+1rR8105HcK
	 Csm8syClIM6bSYP9D9tpOIvkqukvMTgg0ZqU/m314UqT+nTU83qQh7ROlk9eKXkp1cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435760;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dpLOAQRrqysnJHsSZAHDHcS8KD7Ucq5KxuJZ3rOJiPk=;
	b=z3YHqsutNj0jUBXl8Zt/VHQ0t1ENVZ4scXGH1WOQfY0x2c/5zs9DevPGcCZjvWKc+vtp
	 taxjl7crE3Fq+ytFgbxKWsmtCyXdH7G7DiGOmRsFwKSfHZGH6nBQurnayS9xOM/FZyPBd
	 GirhcPVQ62jDYhxdzzH9ooQ5xfUqGhd6kl+OhqW4I9Mce4ohhKsbtOaeukV8MXcaD+iV4
	 XBnuK/2oapunpCh8cacpFBfIlCn9nBZlzzY97hJUaIt+msCLWJa6s4U5V57WB5n5cnxYG
	 Pb39XlRGgMbqmyiYyBzaLSvosTw94Q22O2DBCAoZz0I7yPjzucWAXnSOJL+f9y4QLMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W4uCeD7C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B20F606A31D;
	Wed, 16 Dec 2026 15:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W4uCeD7C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F4501F00936;
	Wed, 16 Dec 2026 15:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435759;
	bh=dpLOAQRrqysnJHsSZAHDHcS8KD7Ucq5KxuJZ3rOJiPk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W4uCeD7Cc64o6//5lSA1tZ3ZMXpstcF1XlVebzJwFXWKQgVVb96UwjbH2CpisEaa5
	 AQDDECMYdiuIZg7Dat3R5lEy9nyXdyk7k6rG4B4TaTOgpzrZXxVzR7YV5j8W14fdfH
	 l2L6lfhqL5qEQwwczbE6035TJjO7HiXnPqq97/aE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	TencentOS Corvus AI <corvus@tencent.com>,
	Lin Jiapeng <jiapenglin@tencent.com>,
	Xin Long <lucien.xin@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 0813/1124] sctp: preserve the peer transport during INIT error cleanup
Date: Wed, 16 Dec 2026 15:49:14 +0100
Message-ID: <20261216145403.194021337@linuxfoundation.org>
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
 


