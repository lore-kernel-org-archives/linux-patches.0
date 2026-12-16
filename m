Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435307;
	b=IHXQJDmkm7JQjXqAIdZWnBnYmM3ik55FZkfhU3X7y6RFW+j9Wg92rRt+NNl56YU0A/V7
	 2f3IT4fu9NdrMB5US+Zb9GWP9Lfo44pNUuuQ6NmabiXNolV50QPrJZswrlOF7H1QeKpLo
	 HMrKrmurfGE3R9zmTw5OnEg7iX0+OICqYSUfYsVeVOcMRWV2+Ug9HxP7iBVP8Fq1H0OT0
	 nJt04tAOa009hfLI+LKJxN1bGM5WaoS0k0n8mv5HHTM7ZsIi3koyTTo0CQW/Ad9ruv3vB
	 EdjHTY/BtaPNyVev5/zrdwQHkGarXtFOu8Ez8DXn+EFPQ8nnuMDNGsgxobWLL2j9ADw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AnCXDmVHtMAs3kHZYVAk6M4MGAoVNBPB7wVJXaPD8QY=;
	b=A+PH/SmTSzX5tUA8sIlh7FgDrCuwCmB2lbI3YHxdvlVEEh9CxPs/8LGaoj8WDylWpale
	 cAqB2g0LZfY1yVs4007ut4RJMZwQ/RyJem0H3Hqk4/CdPV0iNtCKu8sYbDwkXUATjYuQg
	 XE3ncOxuBOrxdi+a0cTsCq/JRTPh289nRBH1feu8LXre0toiY2E4qBpwdE5kFjZxpNALp
	 kIAJGAza23V5V4SBSgZMNxcxUHpPgfIX3MUN/QHAJIxAiUKFunc8czAhc0K04sCd4tWZR
	 ol8Va0JBllTmFx9qeVENabg0Z3tB5S1ltuYMjkb5o7NAd/qfz98X2u/Q24/0JlubGFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="eJmYq/Lk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB4C606A31D;
	Wed, 16 Dec 2026 15:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eJmYq/Lk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C85AE1F01568;
	Wed, 16 Dec 2026 15:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435307;
	bh=AnCXDmVHtMAs3kHZYVAk6M4MGAoVNBPB7wVJXaPD8QY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eJmYq/LkgWzEw0rrOHbeuhN92xCFD6U7DrWqQRhCdwT/x/DKdi3MTI8gqIaM1jcJo
	 Bfa5euf3XFdED9JLXBXUOuApbfgLybNOQhu2NkyFYplmycf9VIn7gem71eehmuTEmj
	 9uPPaDzQMkGyaUJV/9M7uZg5cWdwnz8+l75yek0Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Perry Yuan <perry.yuan@amd.com>,
	Yifan Zhang <yifan1.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0652/1124] drm/amdkfd: test copy_from_user() directly in kfd_criu_restore_svm()
Date: Wed, 16 Dec 2026 15:46:33 +0100
Message-ID: <20261216145358.990658404@linuxfoundation.org>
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
@@ -4252,9 +4252,8 @@ int kfd_criu_restore_svm(struct kfd_proc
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


