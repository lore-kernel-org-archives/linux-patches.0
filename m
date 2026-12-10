Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914320;
	b=WedQd7Mn+szgyAARnfhmIuicS8zvkGqpcTidiIqR7Jewwta02U0EHrHTK7h8O+iKZ7Yq
	 Lw/GkMtYzXBKs2ncsVe85bG5bTnQI0PxTfL0LrSbCIJK8sRj7Xwc9zFhkq01WN93dGa+q
	 ZTy8LaYVrX2NnVW9nkINHunK9imcgoV/zdZDObbg1Qu6kcaKnbwFyxa3UUc+4Az/Pzb/2
	 sy0aQQSlg08ia/AknQVe6rlnpGAv6SL+6WAPtDSHzaT0G6I30rkmma875jk8gQKHTPo9U
	 oqVADSIAm97unC+g5PuhuhhDlCyAR58MLwJmLoGI63aCf2mIJe045PYdixjjKJWufXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914320;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zL2L68cedUTK+1Jvj1kyjO+Mibm3crhDg5Fbzw2+bPA=;
	b=uZnS4wHjRFfeVs9jU3rCPv0yCbgnHd6HuwdygYXAHVQlEh2bGngJCnCVIH55WW2JqQ5Q
	 OPNyj7NBNPnATPWPyOTAV3zwHQE3LAVE8SE0PMa3CAefrwgf8zvh83QLgwoq+nnNf3Ai6
	 lUml4ALrpCEftdsfMH3sE78OtsAHrfIhXOHHlO3G3FoA+8mmRNCDZntO/gkG4Gkf/0VhG
	 cCvT/vTdFt2vjL95Dq7XdS8u6LRfmtcHNjUIEnlaCzRV09/HXd7j4jHulYFhw0aJe2m2E
	 k06Jy+dCDYelmA5FQ8JHPzBQf2iv4LgzID+m/uf4IfmxdvTigzd/cz4FRblJTG+CnyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rZ+3gECK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D47FB606A31A;
	Thu, 10 Dec 2026 14:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rZ+3gECK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 317B61F0092B;
	Thu, 10 Dec 2026 14:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914320;
	bh=zL2L68cedUTK+1Jvj1kyjO+Mibm3crhDg5Fbzw2+bPA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rZ+3gECKxXfPC2uk7oCivNcZa3mRz/9ceU0PdvJ2fClFSPQr0TWBsKCL4MwCAZkum
	 hkaitz3ib8f2FaBzzRPJahYw/0CR6cB3PltfUY4MfBYZNn1KPBH/7gWIoxir1RTmCl
	 +XBq4uqoAHlIwGcotMp88yMtQBNpQHHqcwX84RsA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gu Bin <gubin@cmss.chinamobile.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 187/592] tools/virtio/virtio-trace: fix swapped read/write label in path error
Date: Thu, 10 Dec 2026 14:34:18 +0100
Message-ID: <20261210134037.249960693@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Gu Bin <gubin@cmss.chinamobile.com>

[ Upstream commit 2d1f56e5868d5d7c9cb804fa54eef4b580024599 ]

make_path() builds the path whose direction is given by
this_is_write_path, but the pr_err() labels it with the opposite
direction: "read" when building the write path and "write" when
building the read path, pointing the user at the wrong side when
path generation fails. This is a cosmetic fix: only the error
message text is wrong, the path construction logic is unaffected.

Swap the literals so the message matches the attempted path.

Fixes: 108fc82596e3 ("tools: Add guest trace agent as a user tool")
Signed-off-by: Gu Bin <gubin@cmss.chinamobile.com>
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261104081903.1834-1-gubin@cmss.chinamobile.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/virtio/virtio-trace/trace-agent.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/virtio/virtio-trace/trace-agent.c b/tools/virtio/virtio-trace/trace-agent.c
index 7e2d9bbf0b843..555521fc8bfd8 100644
--- a/tools/virtio/virtio-trace/trace-agent.c
+++ b/tools/virtio/virtio-trace/trace-agent.c
@@ -130,7 +130,7 @@ static const char *make_path(int cpu_num, bool this_is_write_path)
 
 	if (ret <= 0) {
 		pr_err("Failed to generate %s path(CPU#%d):%d\n",
-			this_is_write_path ? "read" : "write", cpu_num, ret);
+			this_is_write_path ? "write" : "read", cpu_num, ret);
 		goto error;
 	}
 
-- 
2.53.0



