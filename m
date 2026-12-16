Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439149;
	b=KNy0XTxllda+KhLG1jzhfIs8xN/BaqpwWCFPzcizDn1cN44kY5ifyKc/IchgjJ+fqe7C
	 buRdlKqyyQ+Vzo82TNkK5rovszflJRN8PmS3eIPetjkWA9UGM0MaPC+h7MbjmAAz0Wlj1
	 M7LuolvS0OAAjVnDytQ/qeZQLE9usGqlwsfJ6MEHZhy6MLwUZOL+jX5co1djR46VLykET
	 0IospXXZap4sFwMS+lEa3422K35qBgHncixNmEmzlQXczt/Yqpd5vuajaDI2x5fNn7qeZ
	 GxmE5iogc6AdsX0i9q9Sz3T5vJTtAVf1N337J95H3yRiP0k7RKDiP5rion0Qh5Xj2LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439149;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qwe0XFZyuIW7+tCJSuHcAxwt6NpGkbYD70o5Uw6CkdI=;
	b=E8yR536R5BE1WUIAyu29WAdDBaBuG1fK7vGP0O9P2rjP4kjLnzVQgibxkhDSrejrzj8J
	 5+hAPC6sV4UKq+MSWVKxWsIIbkzibM+wIzkI0MEl4PQuciuL5oJ7BxN5I5Dklrtqh0JTq
	 16iWjeABHUEJYqz63Wh6Ffis7yKwzRmqZ4yrNZkTh3HHhMksQNx8bo2JNzh8/4rRiGOem
	 qQD47QAx7LDcFk+5Dc+wCF/dIYlPfSMmw08+lLN2AuMb9Ei6MnbKv7P+AbzmGh4c9GgLb
	 wXf1g7EcqBUv4RjfWDaJdjT8p6jxi0QrXPDKQDe16D83HcAKYJwWWzrMdDkugKQGCPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uRXa9U4f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A1C606A339;
	Wed, 16 Dec 2026 16:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uRXa9U4f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8EBE1F00936;
	Wed, 16 Dec 2026 16:39:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439149;
	bh=Qwe0XFZyuIW7+tCJSuHcAxwt6NpGkbYD70o5Uw6CkdI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uRXa9U4fxf6lsvC+eQB+/3LMFk+PiX3BZ78zCVWvC4baTGA3QbRD5eO7x2mZQzv1U
	 bncujR3DlCkr4QD5Jl1fvBU0OalpsKie0XmjBtjvC1g5M4STwWLysBahPGaigkSmWb
	 EIYYPrzUvYqFLmPw8WdUtpCyGhJ9/clVStbhtf8U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Perry Yuan <perry.yuan@amd.com>,
	Yifan Zhang <yifan1.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 558/986] drm/amdkfd: test copy_from_user() directly in kfd_criu_restore_svm()
Date: Wed, 16 Dec 2026 15:46:57 +0100
Message-ID: <20261216145342.301253543@linuxfoundation.org>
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
@@ -4153,9 +4153,8 @@ int kfd_criu_restore_svm(struct kfd_proc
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


