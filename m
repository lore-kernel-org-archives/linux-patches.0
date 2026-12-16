Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436442;
	b=IZoBxuhvugFhlsv1lIrHZa8XmqOdyOs3LS/MU1nTXmJiJDF4qIbl/FfV7JDbcQB/RSJP
	 igFKDg9/xjfLks7p51WO7672oGYVPndoL3PAs3Gcg237AUGEjlBAORqgJv2xWDXNJSpPw
	 q2KUZNFu4yq7FKcAdzOYIFAtSJsopf+ji9ndSd4LBXJOoxjpDq1TOIbd59Ft5P9Z6NneA
	 Pmv41MZ4wsWOhmK4xalZ0Lpb/upcsr1aJqnvc/T1Q7XWXK1lv68JGDNmW/BtIPaOvz/ns
	 bldTk7+3+RmPGGPcH1L5ljAxtSLoZGUDTPI6wjg+iE6vF6DW991FAuhMA0ZSqPGS3iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436442;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E4sem6Xlk5YUuCgTvLzkL+yZ7AwoX3PGC4XLiOedl8U=;
	b=3uHQPYLt+gqmyyuFjSrFLz6tbGEl6PHNNSAAMJcRUxUm0YMUiFcbq1DNsVXOgj3EUjjP
	 WyeMrkYczNKlV1SSaw+mKpVsAGK655PVTFkuR5sLArGrB/+UhP4TP+Eqdchnjp6YzKUe4
	 oHmSj7U00qzNK8jPsHkSSB2sn1AgzYBQcUXIt5gXYTTVtw62xVpOvHGI3jXe45q/h3vyV
	 i4T/i4dIjuBi+6cBUy/O5VrTjQqk942beLplYlC1/HZQxmY7I1rrtwPmPOpob8WHkUj6k
	 Y+pPlDh+HJg00yF0qv2hTZ2IsiHgrqWGYhsRGTHxQAcoBqomnsA2PusISHIYShe2q8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cJZ8yX37;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0866606A31D;
	Wed, 16 Dec 2026 15:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cJZ8yX37
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A924D1F00936;
	Wed, 16 Dec 2026 15:54:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436442;
	bh=E4sem6Xlk5YUuCgTvLzkL+yZ7AwoX3PGC4XLiOedl8U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cJZ8yX375o5+Qz4gkiQ4kHp1yC0NZRZCtmeMrtKBcIE8I4TTx6sqAIxgiszcoBpJW
	 vbtcHKnOP66UyOSyv1tLEbX1I52TbGYtx3y6oDnd/MAdB6XxySC7Zq5p508J2VkF01
	 +RbI3MjRu4/eodLCt/+nmMTxpNJgLN2BnRj8hrmc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Sashiko <sashiko-bot@kernel.org>,
	Stefan Metzmacher <metze@samba.org>
Subject: [PATCH 7.3 1056/1124] smb: smbdirect: give back granted receive credits if a send fails
Date: Wed, 16 Dec 2026 15:53:17 +0100
Message-ID: <20261216145409.232982594@linuxfoundation.org>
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

From: Stefan Metzmacher <metze@samba.org>

commit e1e34913f139dde235d56adf0d1dcc924a51f16f upstream.

smbdirect_connection_send_single_iter() moves the receive credits it
grants in the message from sc->recv_io.credits.available to
sc->recv_io.credits.count before the message is allocated, mapped and
posted. If that fails, the peer never gets the message, but the
credits stay accounted as granted, which permanently shrinks the
receive credit window of the connection.

Give them back to sc->recv_io.credits.available on the error paths.

Fixes: 54abc694ebb8 ("smb: smbdirect: introduce smbdirect_connection_send_iter() and related functions")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-27f04b17-0356-40b9-94be-b0b865fde826
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/smbdirect/connection.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/fs/smb/smbdirect/connection.c
+++ b/fs/smb/smbdirect/connection.c
@@ -1264,6 +1264,13 @@ err:
 	smbdirect_connection_free_send_io(msg);
 flush_failed:
 alloc_failed:
+	/*
+	 * The peer never got the credits we granted in this message.
+	 */
+	if (new_credits) {
+		atomic_sub(new_credits, &sc->recv_io.credits.count);
+		atomic_add(new_credits, &sc->recv_io.credits.available);
+	}
 	atomic_inc(&sc->send_io.credits.count);
 	wake_up(&sc->send_io.credits.wait_queue);
 credit_failed:


