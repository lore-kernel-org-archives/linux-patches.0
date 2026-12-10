Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916725;
	b=t8EqShEk39J7lcaaUrfSGOAjGfzDUwSu3RBwTaFry006+yf953ISzFdAByOxiwKWT941
	 vyu8SbXhcsdMZ5XaqCNam4tC8xL7y2lb/awKKf+cDQaYoK8MWPk4CMfuoXsnVMWU5JqgN
	 i+Y7IhW5PpVA9NA87lmmG6LXB505fIx/qxfq97EyGdYAe7lxYS23vUjNchcx7x+ERuiQP
	 tVZYQEl5rL0aPLIHpexDaAHqQQf/7lyoCT2W/oDrsBcUVjOt8FJcXbyUqoT3l+cd4x8CI
	 LpSsA8UUtuURWKuUixE+QlhMofOVeSydy8f277Eowf1ykUEunDAqAIqBt73xvDJPj4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916725;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qfeNaYqBBYvVI2t7KCEP/IilNeBRcidwg7iU2ZpFs2U=;
	b=uBK96BxGydEE8nNTF6KFqZ5uJXF/1dl+nZPeJ2dhc0nyl6q5Rf0CjWKDUPDoxoO5u5fK
	 vacX0fM/IjfhIAwKHs3MOx0YRriXuuHo329tdL6FAiilgUKH80ILfo/yJ46Xhl5pUNzeB
	 YMVu2MxkWa+QVkTW/2FfdhY9M8n27B2ZNRPVzWjJxK7sSfY75OUo7XsgV3OeF/KD/2dkY
	 MwlsQZyduiijH1zsoFN0oonZvdaTgu72TZzQUoHrq64Ppu7s60bigy//gidSmoJGeTpVJ
	 itII6Yoo+PNQXHAXznV2L4U+XacQTtQlCxgCUdlvIo+nSanV+PfBZ2EonbPEmZwLd5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F+F+IKe2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE249606A31A;
	Thu, 10 Dec 2026 15:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F+F+IKe2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E92D1F00A04;
	Thu, 10 Dec 2026 15:32:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916725;
	bh=qfeNaYqBBYvVI2t7KCEP/IilNeBRcidwg7iU2ZpFs2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F+F+IKe2CVVuQM2jrdDstqsDQY36c5J4wd/qzyc79EK2KE3lwU191JUeO7WAJnPCI
	 pIujfJKW+Ciy9f0OkEf0LvDr7KWhxtO3PP6KUjnUctwCtBi0qnzsxvY6lek1x3Twja
	 AMAHT5c1MZyM24p55aek2qNvjVdGXMXeumyHEyNw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeff Layton <jlayton@kernel.org>,
	Benjamin Coddington <bcodding@redhat.com>,
	Chuck Lever <chuck.lever@oracle.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 438/502] NFSD: Retransmit callbacks after client reconnects
Date: Thu, 10 Dec 2026 14:39:46 +0100
Message-ID: <20261210134034.753785341@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Chuck Lever <chuck.lever@oracle.com>

[ Upstream commit 43b02dba110e63e5f8180248920032422ac8c1e4 ]

NFSv4.1 clients assume that if they disconnect, that will force the
server to resend pending callback operations once a fresh connection
has been established.

Turns out NFSD has not been resending after reconnect.

Fixes: 7ba6cad6c88f ("nfsd: New helper nfsd4_cb_sequence_done() for processing more cb errors")
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Reviewed-by: Benjamin Coddington <bcodding@redhat.com>
Signed-off-by: Chuck Lever <chuck.lever@oracle.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/nfsd/nfs4callback.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/fs/nfsd/nfs4callback.c b/fs/nfsd/nfs4callback.c
index d47173d98eef7..54344b3b28116 100644
--- a/fs/nfsd/nfs4callback.c
+++ b/fs/nfsd/nfs4callback.c
@@ -1195,12 +1195,21 @@ static bool nfsd4_cb_sequence_done(struct rpc_task *task, struct nfsd4_callback
 		break;
 	case -ESERVERFAULT:
 		++session->se_cb_seq_nr;
-		fallthrough;
+		nfsd4_mark_cb_fault(cb->cb_clp, cb->cb_seq_status);
+		ret = false;
+		break;
 	case 1:
+		/*
+		 * cb_seq_status remains 1 if an RPC Reply was never
+		 * received. NFSD can't know if the client processed
+		 * the CB_SEQUENCE operation. Ask the client to send a
+		 * DESTROY_SESSION to recover.
+		 */
+		fallthrough;
 	case -NFS4ERR_BADSESSION:
 		nfsd4_mark_cb_fault(cb->cb_clp, cb->cb_seq_status);
 		ret = false;
-		break;
+		goto need_restart;
 	case -NFS4ERR_DELAY:
 		cb->cb_seq_status = 1;
 		if (!rpc_restart_call(task))
-- 
2.53.0



