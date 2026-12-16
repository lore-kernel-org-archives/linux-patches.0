Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445225;
	b=1gA8qep2lqWAcMiwrXyiKz9XySF6YD9fyJxNAXbhFI9oL00nKaQr9dRcEo1Zw2tTr0NC
	 CDuqcClgx/KVNoDSpfoep0zKSLksiZvyzILRZ7CW82IojSM66m5+JBoE19d+Bi97I1i/R
	 CsWzoYM8H5tSMezvD33c/2Hb94E+nYgCdCGXfqH9fCIxeDxrbtZXfb9/iPL29eSlM54Mj
	 cOb9qwTDdW+l0AINCmWFMGO+KJd5t5I4pTeGxEhExKQOGRXdfVtsm/xaXrJ0ED1xLMOJ8
	 ThRTBt3fwAGAgZvhd4lEvpdJv2eM+yUrGCsO4iMgLv4BHjQzzuttCNg6Czxdy4Gs6Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445225;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7sv1/KvISIiCefKxNUJ/o2Q6p+/i1QcqAVlGHZLTLZw=;
	b=ccrMZLoLFemPAcbLCEQH84swLPdg+LyKfWc1V3dreqgAtkt7mON27BWuLSCedScXrYO3
	 Un0aDsvVHHzGK+S6pKUjGYkqDnSZ5ATbZlXKG4AVkxwvLABugka9SxC7VL+nBuXk3geQy
	 lVg3Lg65UZlT4n/BXRXcO7PgGX1J+QQvaJKrOls0FCW3cIPBc3SMCoSVb9JrNPHYj8oFR
	 2EbnOhPjUP3aArLWF/rse44DE59dWGA6J7vG3OLLEn4NX5YqYBSGFpeExn2/9UXYb/5NU
	 k/eQ5SXJzDEsVM8E5H5Qrwv8VzCS8zlnJWCOc6PimxXn09WUxDEseddZIORM6DqTehQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xT4oh1qt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21260606A31D;
	Wed, 16 Dec 2026 18:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xT4oh1qt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EC851F00936;
	Wed, 16 Dec 2026 18:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445225;
	bh=7sv1/KvISIiCefKxNUJ/o2Q6p+/i1QcqAVlGHZLTLZw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xT4oh1qtBTe31b49ocjRKY0y7OZpgIMQY8msOKay5wgblbGEuzNMZcgc1DBrlI5Uw
	 AvPae7sUZwk0Qyvjn1V9SynNTut9OtazoAndFxOGwqfdLhSM7pi1NBYTLab40G9eb8
	 JPy8FalmVQm9APxM96fN7V1xf/LKne+UEhB31XyM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Perry Yuan <perry.yuan@amd.com>,
	Yifan Zhang <yifan1.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.1 384/540] drm/amdkfd: test copy_from_user() directly in kfd_criu_restore_svm()
Date: Wed, 16 Dec 2026 15:50:41 +0100
Message-ID: <20261216145256.914644155@linuxfoundation.org>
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

From: Perry Yuan <perry.yuan@amd.com>

commit 78d6ce3c0ddd98fb2c96f7319a21ac9cdd82be26 upstream.

copy_from_user() returns the number of bytes not copied, not an errno.
kfd_criu_restore_svm() stored that count in ret before overwriting it
with -EFAULT. Test the return value directly so ret only ever holds an
error code.

v2:
- split the original patch into two, one change per patch (Yifan)

Signed-off-by: Perry Yuan <perry.yuan@amd.com>
Reviewed-by: Yifan Zhang <yifan1.zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit ac886aaae63ef5e57c71ffc0b4177e1b09dd2b43)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c |    5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -3855,9 +3855,8 @@ int kfd_criu_restore_svm(struct kfd_proc
 		return -ENOMEM;
 	}
 
-	ret = copy_from_user(&criu_svm_md->data, user_priv_ptr + *priv_data_offset,
-			     svm_priv_data_size);
-	if (ret) {
+	if (copy_from_user(&criu_svm_md->data, user_priv_ptr + *priv_data_offset,
+			   svm_priv_data_size)) {
 		ret = -EFAULT;
 		goto exit;
 	}


