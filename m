Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917894;
	b=tFMUXaXkpqRNnLaMUGPy596S7nAQzBs3yjO15Z520CzfxZihsbfubM3HRXH3q2FiQlAi
	 Uva5cn5o6iCvyjmVaZaBninbaC94T5JSE7c1y3PDggfg+HyHy1UfSxiBxOjF+4zxKrkRl
	 qKJ1Haq9QnEST1sr6ki4skhgjo9vorW8lk8hTRI9CLCubZqZgVAW5Xq6A1LoYP80qQnv2
	 8bEl1kYzVNquAdwPL42XmPJ+t+uuzi2ImYOq6twpfv8PWQQCtEhUFY7CrJLhvg8wQ/f9G
	 HC9Y74cFXR2yZNVUMXATrUf4X3EiLfvKU9AoRXwmXocXO2quvLjCwh1JyuSpSTOBEwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917894;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cdrr8u0dluecvRFDRa8+EgcRgcqp2y7ufTp7kvAbTBY=;
	b=k7iAWM0Oz+92E7r+5BMpUgmlJ/4UE2O5jL9wqaZ3Mg4vXZc4pobJgmPfge7XVwv9Rqie
	 Vkn4wtYptKFk/TqexcloKmfjuS4cy9ajuPk2Q31zCIJwBLP1O3gs6yQKpvTGQP2JVlEr+
	 kTm7zFOUk+/GPqXJ+AIMVYJas2k02bnbjshyo4LKpUzbMUxKPezIgGq5uhVapwpQslN7m
	 kIZZJUiMJZa7p3mJ5HhP9Rs1vTg76rgpF0S35sATk7AJ4WxRgH+ULygMrMrrW3ok9NDIY
	 9XlciWjNQ0UgqaXyMqQ11/jV5v9CkJYGcgsXR2QAfQ1Ze2LqM2/A9D6I82paOiuYxPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rI3R447A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336BB606A325;
	Thu, 10 Dec 2026 15:51:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rI3R447A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 859D61F00A04;
	Thu, 10 Dec 2026 15:51:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917894;
	bh=cdrr8u0dluecvRFDRa8+EgcRgcqp2y7ufTp7kvAbTBY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rI3R447AxqmBzR1izByKEQy1y8CUq1AciUfxoUajcghH171m4JQPXIYoYj6UOMzzh
	 ZhfGV+wOaTeC0wBNUBBztMEgyMJynQgeBzw03WTvGQDSTozV3UP6G4DJ6rWf0Hguys
	 XN9XIEx2zH/MMNps++EeA33Q+J5rcrXHSXXjbkxk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeff Layton <jlayton@kernel.org>,
	Benjamin Coddington <bcodding@redhat.com>,
	Chuck Lever <chuck.lever@oracle.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 390/443] NFSD: Retransmit callbacks after client reconnects
Date: Thu, 10 Dec 2026 14:39:53 +0100
Message-ID: <20261210134030.446680697@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
index 272d3facfff9d..d9239ee6cba62 100644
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



