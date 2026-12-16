Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445075;
	b=ewgeWQrMaMt2vP1y5HXFe0CgM06HgHGdVSUOoaiYOxvQOEx4vWr6mACdl9ri64h49woi
	 xMlube0zoDW2N2XaKg/8BIc/VsU1SocQsuZXQO1hlqu5zC/Ls7nUyR0wSVDGdHKBDW/bd
	 jUx5e/4cU+a87BEf16Iex72B2mdRIIu/QyswaLQlAkv6FAwpXPTfMrh2+ZCV6wcyldGNZ
	 G3pjRyAhWJ6WxCcAc6H5z+L6ODziTI7/ZuzbPrbuWIZxvpWjCu9vKgVQhpxLTJ3ZC8Jly
	 L2xX6qmF/qE/kohgrEetZYlh8/+eRgfZBTwR4b2p0VPY437UNrekduRLjm6ekMpCFSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445075;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sOaNR0GMIx5WGPvu26RylrYi+6rnIFU8/rL1tIM8Meo=;
	b=UWBAqWonX7xjXvB+YBHgmychPF6M70vZXh9Ri1HNBA0PJ2T6YnSO6NhMrVD5zzQRapR0
	 9f6f1UlZCS4GdqanphBoxcalUD1A9G+HtJEeCEFpg+0zEZohUYv9IY4e/9TezD4SLct8U
	 FNEcqfbOoVRnySa7IspWq19bz77bTE+rmgRBRSJ8O2GdKQdsCxkwVHRTo+zQ0WdGW3+hG
	 jUM1qkQfhTKjkv9q246BsB40hI4rzgR8gN9mreoD+tDDyjKkgbm5NM5bS5c6X+o7Q2Qvp
	 7X5j8j52rrNjdeYVABh/CplSPXcycsXJVDz92a0Fk/8PZQIoC15q+9sy9dOcmFjpkRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="wS/vAHVc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98304606A31D;
	Wed, 16 Dec 2026 18:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wS/vAHVc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E55BA1F00936;
	Wed, 16 Dec 2026 18:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445075;
	bh=sOaNR0GMIx5WGPvu26RylrYi+6rnIFU8/rL1tIM8Meo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wS/vAHVc79orK125enMpiM62H0pBCOaepzSGyxifkqN0p2NyMncZvNWYPOITjfL/M
	 6ZyzTqxnc7JUbtxkF9ZXSXTlTwkKPU41miAcpYeKHT3hGz+H2+Yt6bH/p8uBX2U8A2
	 ZhTv9vviO4/HxJj25VdxiUbMytOXK3YNiKnTSBPY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jim Mattson <jmattson@google.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 331/540] x86/fpu: Bail early from guest XFD update if XFD isnt supported
Date: Wed, 16 Dec 2026 15:49:48 +0100
Message-ID: <20261216145255.453193123@linuxfoundation.org>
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

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit 389bafa29e91827ee95127c40893e64295e4499f ]

As is, KVM allows userspace to set guest XFD to 0 even if XFD isn't
supported; KVM unarguably shouldn't try to update guest XFD when the
kernel doesn't support XFD/XSAVE, but fixing that flaw could potentially
impact KVM's uABI.  Thus, ignore KVM-requested guest XFD updates if the
kernel doesn't support XFD.

The current code is subtly fine and does not corrupt guest_fpu->fpstate
by interpreting it as an xstate structure; xsave.header.xfeatures is
modified if and only if xfd != 0, which KVM does reject.  Still, it's
more defensive to return early and WARN if XFD is not set to 0.

Cc: stable@vger.kernel.org
Reported-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261119001506.64568-2-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kernel/fpu/core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/x86/kernel/fpu/core.c b/arch/x86/kernel/fpu/core.c
index 2805ce8f0259c..17cb1f5e7c3c3 100644
--- a/arch/x86/kernel/fpu/core.c
+++ b/arch/x86/kernel/fpu/core.c
@@ -296,6 +296,11 @@ void fpu_update_guest_xfd(struct fpu_guest *guest_fpu, u64 xfd)
 {
 	struct fpstate *fpstate = guest_fpu->fpstate;
 
+	if (!cpu_feature_enabled(X86_FEATURE_XFD)) {
+		WARN_ON_ONCE(xfd);
+		return;
+	}
+
 	fpregs_lock();
 
 	/*
-- 
2.53.0



