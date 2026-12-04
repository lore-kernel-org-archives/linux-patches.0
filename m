Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386682;
	b=iP+i+Ew9/jSZpPh4y1eRlGi1O9UONk69SfCxAC6FwE6evvBphe9FHhK6OcSG4yXzxbHm
	 JQiZjLf/ewKWR7BT6KOUfpfdBnq++DACmgpkqZ3DIbYNaPEx1BzKhzRCsZm9dV6lwB90E
	 NJgRX3xr+v3h8OY350oOn8oPt5ZN1GhZcYCC/AdXeJfXTt1AytaYGLOMHviQaEeGsVXAs
	 NLCmsvHQpsxbAhY5136V+DKIIDEHx/LBZBepFO1vntpHC0IDE15qTGIvoVTU+BiDbG2UG
	 tX/vKNia1WlSbdbCbR5um862tDRlmWDjQU+dkF/K7b1AyvMjD2+2zfU3SRIAjWH1wxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386682;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LIujCSFNJsOtei386rNHBPFdkPIEkxmJI5U3258lb5g=;
	b=k/1qCPOGI+zZUTPqaaVO45KlSukLJngRHx7yEP6/J3vjdcPAkD8q+bZ97Wx0YvE62rsX
	 ja/7dXrjwW+SxCmO5tI7HAeUXbkExDQ/N3wzpJHI892Bq0kMobvUtwvfxislO8AKQtMfg
	 VWmt3bQnUdT4SJB2iEKMTtp8HRL21HUuy1z6la9O7ZCOmPDJV0DzGzpgH9goFHFX2dj2W
	 eZvEvNrUWiCJKUPB8KkQy9SsnJULRjfGL0cM86wlJnMC+iBlpLZ+/+NXPFvhVrxGBy3AE
	 8vHXtxbN1XqYKWh2AbAV5gx1AflBr4JJKmpLfJ4aaapo8JiXUu3oh4l0eN63WObw3DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XpkxINKU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4E7606A322;
	Fri,  4 Dec 2026 12:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XpkxINKU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 034AE1F000C2;
	Fri,  4 Dec 2026 12:18:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386682;
	bh=LIujCSFNJsOtei386rNHBPFdkPIEkxmJI5U3258lb5g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XpkxINKUtuXJfRAG9xsTLtNo6rcNVIvPZAnIHFxyn/LMBg3jkk+xYGevW5B2LATQp
	 3n+tumzqmWF/pC0I9n5AaMJcKDNSa7n6GipmdLnArMet8wLimoix7iVzdwkWcfIFyj
	 PlzzBgAlkI6z+Ukq7ZX1WfN/pgwhxaXE0jX+BfZk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gautam Menghani <gautam@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH 6.6 1066/1167] KVM: PPC: Book3S HV: XICS: Update irq_type for cleanup to work
Date: Fri,  4 Dec 2026 19:08:13 +0900
Message-ID: <20261204100729.965386536@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Gautam Menghani <gautam@linux.ibm.com>

commit b9d9a8741752c5b42c65b1c8dffba867889b74e5 upstream.

In kvmppc_xive_connect_vcpu(), if any failures are encountered, the
control flow jumps to the 'bail' label where kvmppc_xive_cleanup_vcpu()
is called. This cleanup function exits prematurely since
vcpu->arch.irq_type is set to KVMPPC_IRQ_DEFAULT at this point. This ends
up resulting in wasted memory.

Fix this by setting irq_type to KVMPPC_IRQ_XICS before vcpu configuration
starts. This makes XICS initialization symmetrical to XIVE
initialization done in kvmppc_xive_native_connect_vcpu().

Fixes: 5af50993850a ("KVM: PPC: Book3S HV: Native usage of the XIVE interrupt controller")
Cc: stable@vger.kernel.org # 4.12+
Signed-off-by: Gautam Menghani <gautam@linux.ibm.com>
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Signed-off-by: Madhavan Srinivasan <maddy@linux.ibm.com>
Link: https://patch.msgid.link/20261012082922.218799-3-gautam@linux.ibm.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/powerpc/kvm/book3s_xive.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/powerpc/kvm/book3s_xive.c
+++ b/arch/powerpc/kvm/book3s_xive.c
@@ -1940,6 +1940,7 @@ int kvmppc_xive_connect_vcpu(struct kvm_
 	xc->vp_id = vp_id;
 	xc->mfrr = 0xff;
 	xc->valid = true;
+	vcpu->arch.irq_type = KVMPPC_IRQ_XICS;
 
 	r = xive_native_get_vp_info(xc->vp_id, &xc->vp_cam, &xc->vp_chip_id);
 	if (r)
@@ -2028,7 +2029,6 @@ bail:
 		return r;
 	}
 
-	vcpu->arch.irq_type = KVMPPC_IRQ_XICS;
 	return 0;
 }
 


