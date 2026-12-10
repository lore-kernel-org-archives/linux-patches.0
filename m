Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915425;
	b=IrDQC3AOwxg3GUNqEMsh3a7wTyxFkrODu9xYCADVlo6APQv5lgzNpyTxFpBXWLQ6+lBI
	 lwYI6NEmhlvGvpThx59I7vKnSrS4vpgdzkcrUrwAhYQZu5mPjZdIfvq7hCs5sUkJmrxu/
	 HwRd1JkGUyNOsIS5oAFzE5cwJewumgm6PJoeLmCJXgnUnUK2KSFd5D3GiZ6rQHCijc7GA
	 iD94MeA92QLCCopawd+8zypLcCvH8XGtJd8ktHutpfVr7izLBg4+TDUxDhgKZ9rbNGNkb
	 luCOz38w6G2SXxk9yKcTMuiOPM8ZvKZCwk8G2woIoI5JiGHq1KQpOWlJELf8wam4m1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915425;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a8p55vS2aK/gYiXvlw/HeJY6utOfkB0vjfSJj27vVFk=;
	b=NuRa48GHbna887o8y8Na4J81a4dZnMQ649n/1l48Mch2lboQxrB6sVe11bMaQeTsHa4H
	 2n95cYjZ8xsZxJbckaHJfnHpkudmYyg7oVk+FYGVbIw4El8dQ0auMIf5vBzYTGVwNnoR3
	 KPu9cC5l0qdODG7RaS5koG3QRTCR1FhNCOr614HbSEFdW/JUYOK6rwxaQbrEptihOAvQA
	 kLCW1seLGjbncl4V6KdKrEBR0B933AJn3VVbQOewRNWdzFK0p9XfAYdS78VUGIKJXsaJh
	 xd4eJXCFiqsYN4h5j/Dkn383DlVM5u5ksh+R/UJzqLKwpgRnMP1vHM/XDkw+trVc3Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y7D0yFmy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37106606A31A;
	Thu, 10 Dec 2026 15:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y7D0yFmy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4248E1F0092B;
	Thu, 10 Dec 2026 15:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915424;
	bh=a8p55vS2aK/gYiXvlw/HeJY6utOfkB0vjfSJj27vVFk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y7D0yFmyx63zEspuS8tWQlhwaRX1nSAv3TffROCXNiCHTy0TVT04sw0tOm4mke8Pb
	 1fRI+yEPStJ0qgSw7H4v8xBk8OBQ1uxYiLD0nXerRNdYSBu8lxns0PGt/60CeYcaZW
	 66xvsYESxJd5kAdXqcWJR/Un8/+IlaiyWF8NlRIw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jim Mattson <jmattson@google.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 029/502] x86/fpu: Bail early from guest XFD update if XFD isnt supported
Date: Thu, 10 Dec 2026 14:32:57 +0100
Message-ID: <20261210134023.909309515@linuxfoundation.org>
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
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kernel/fpu/core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/x86/kernel/fpu/core.c b/arch/x86/kernel/fpu/core.c
index 75dad6e3c9840..96d0b4dbe78cb 100644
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



