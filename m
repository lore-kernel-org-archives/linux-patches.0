Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913882;
	b=CnjC4a51yjzpIU4H60hnWPLyfkZU5wu3fkvRRiQE1XGbFxtAlLk5ntOjH7BAroIYiCL4
	 Z6tk32Ojm/dTPHCdpJg+FLSNMIWtNMgJ6u9uKaQ7rdPsb5Zf7U62a7BTYeSqxOHpIlB/d
	 7m01d+w+ivQJuNTa1q5biGkkpPxyMTv7QJ7IRkba+KTE4RhrTV5WfzsSnPra00+WnXYZE
	 y0NhLFmFewV2ADXsl/BRfYDQMqh3zhBQ+7LeQXNthHWNQGr+NU04S5qW2ZFx0C/S1u8Oo
	 DwzpGGaZqf2mlXmZO1AzIWD6TxoPKleC06/avsYi3+97ZotYy/nTV3JNPxnpYWSgPgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913882;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vrsHMcpNeMv5cgXc1sdYtF3ztxyOn1/N1OQtuvjUNPY=;
	b=OSo/exl0z9V9IrFHGzc9v6Ef4gZGqv46uV1tCt8xYml8xMmUhvabpvNW8aDE23QijLTW
	 2xQEu+xtR/YekBK6kWZ8J8wE3K6tVPoRFpGUYOIRD2Y/2Hk9zBww5XxvN8FnmSt8enfVk
	 vvjaNHixS8amrN3VpzysZ0qMNYwvj50vB8A0BxgQqeglq1wPitE82ojh0US6EMAw4m1mJ
	 mJpgmNW2CLotuMR19QI0JCZg5uDdgk2S1qNPLJgE0fonU7LBpzP3W5MKAqSXUZn+mKAwx
	 RBzrlQkX6ucthgWSNYTPDZfUH2KM8cqppiwfjPXsGzmGhbGMo9eIDDyz8fMkHAkXUyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iH2aIGA+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C24606A32E;
	Thu, 10 Dec 2026 14:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iH2aIGA+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B86A51F00936;
	Thu, 10 Dec 2026 14:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913882;
	bh=vrsHMcpNeMv5cgXc1sdYtF3ztxyOn1/N1OQtuvjUNPY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iH2aIGA+s2F73Hz/cuS8V1t2KGNdX2dz099OSy0AfeftUkAaJ119NJBXOnULnm0nZ
	 zvFbOBd8vi/YNbP86hvWduL7woQdjCpYGlBP9zZueirbGD85aiJ20PzPvzckfyrFqu
	 EBpEMi5OanNyuqpZGeXtkVuQEruOOy3hT+3ZCwUE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Birtwhistle <daniel.birtwhistle@gehealthcare.com>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 070/592] smb: client: fail SMB2 responses with a bad signature
Date: Thu, 10 Dec 2026 14:32:21 +0100
Message-ID: <20261210134034.176666489@linuxfoundation.org>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

[ Upstream commit 2a5bd7a2bbb787483cd69ecf099e2b591e3633b2 ]

smb2_check_receive() checks the response signature when signing is on,
but a failed check is only logged:

    rc = smb2_verify_signature(&rqst, server);
    if (rc)
            cifs_server_dbg(VFS, "SMB signature verification returned ...",
                            rc);
    ...
    return map_smb2_to_linux_error(mid->resp_buf, log_error);

The status from the response is returned as usual, and the caller goes
on to use a response whose signature is wrong. This is the path for
synchronous and compound requests and for smb2_writev_callback(). On a
signed but unencrypted connection, anyone who can modify the traffic
can change e.g. a directory listing or file attributes, and the client
accepts it.

Return the verification error instead. That alone is not enough for
compound_send_recv(), which still hands the response buffer to the
caller after check_receive() fails. smb2_compound_op() then maps the
status from that buffer again and copies the payload out, and other
callers look at the buffer on error too, e.g. smb2_open_file() parses
a symlink target out of a STATUS_STOPPED_ON_SYMLINK response. So also
mark the mid MID_RESPONSE_MALFORMED, and have compound_send_recv() handle
it like a mid in a bad state: mark the earlier mids cancelled, so that a
CREATE which did succeed gets its handle closed, and don't pass any
response on.

Unlike the SMB1 fix in commit dc96f01d54cc ("smb: client: terminate
session upon failed client required signing"), don't reconnect: this
runs in the thread that sent the request, and only cifsd should call
cifs_reconnect(). And fail the request whichever side required signing,
since a response with a bad signature can't be trusted either way.

Found with a static analysis tool and checked by hand.

Reported-by: Daniel Birtwhistle <daniel.birtwhistle@gehealthcare.com>
Closes: https://lore.kernel.org/linux-cifs/SN4PR22MB28883DAF57E0B4D4BFB1C22AEEC42@SN4PR22MB2888.namprd22.prod.outlook.com/
Fixes: 3c1bf7e48e9e ("CIFS: Enable signing in SMB2")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/smb2transport.c | 7 +++++--
 fs/smb/client/transport.c     | 8 ++++++++
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/smb2transport.c b/fs/smb/client/smb2transport.c
index 31d22af0c626c..f3c08cddb8184 100644
--- a/fs/smb/client/smb2transport.c
+++ b/fs/smb/client/smb2transport.c
@@ -887,9 +887,12 @@ smb2_check_receive(struct mid_q_entry *mid, struct TCP_Server_Info *server,
 		int rc;
 
 		rc = smb2_verify_signature(&rqst, server);
-		if (rc)
+		if (rc) {
 			cifs_server_dbg(VFS, "SMB signature verification returned error = %d\n",
-				 rc);
+					rc);
+			mid->mid_state = MID_RESPONSE_MALFORMED;
+			return rc;
+		}
 	}
 
 	return map_smb2_to_linux_error(mid->resp_buf, log_error);
diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index d67c1d200a6af..b49c4cfb49ceb 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -1280,6 +1280,14 @@ compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
 
 		rc = server->ops->check_receive(midQ[i], server,
 						     flags & CIFS_LOG_ERROR);
+		if (midQ[i]->mid_state != MID_RESPONSE_READY) {
+			spin_lock(&server->mid_lock);
+			for (j = 0; j < i; j++)
+				midQ[j]->mid_flags |= MID_WAIT_CANCELLED;
+			spin_unlock(&server->mid_lock);
+			num_processed = 0;
+			goto out;
+		}
 		num_processed = i + 1;
 	}
 
-- 
2.53.0



