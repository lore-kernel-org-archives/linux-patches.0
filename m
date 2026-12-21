Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869051;
	b=B3vinMcMjtMPiJi1tr1JITzBHoRQXFt5pxXcWsL6A3WpHQx3q4KpSba8oniFm9AHYx+K
	 iayYi17uewRjVyPJOzMOuW2Liz/huOEQIJ6T314uASqaNs75YghBbs+mjWaUgKtNB/+SO
	 B9PzN1fwYdb1qJcsslNfPxFSJA5VrE2JFq/aS/8CgJ9ndcwJYrkFiwx8+uwVAz1whxIPf
	 UV266/OBH9TXGn+tYYfZXHTeugLkGaw3AckbP7a9G+jHAkI9FYEIbqNwMm1+oOEFegGcO
	 UZvfu23lKHmohmyZrIuSm62aKwhvIWgS876NWzBZxGs0aaX9kan1lcuxf2oZuDuooGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869051;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TAMoV4gchUXx/ccrMlrLcUGzejJy3nGp5a6C51dqT8s=;
	b=p8Ew/KIfDu8vGx88YfP3DkHXDWHwgD9T+ArxLSqpUq1Zdqm9kOc+XJOspBfnPblT+fZw
	 HMcw23eB5w2OysEgLhNBqlLCQV0L5h+J2qtfn7ZKNu9TjxG0vwCLjTZGls/SEiAJ6q7pO
	 duxUBCcvuZkBnmnQPd5vjVNC/2vpfMkuzKFKivgMNqWhutjQnSO19yhOcMi8aJl2bKb+Q
	 FkUQ03H8fB7aE3qBUcCaAYZrN10Y0GPyVRkUGBgEHC3tRR1aXkkx7uNKyHD1TERiJVvXU
	 Dq1U+eLaBLItttP9Uax+Er9CA7egKtAdo6KaA7pzn4d1F1lQF9mwemXPMFotGvcaN3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=14FI89Rx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AF1606A687;
	Mon, 21 Dec 2026 16:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=14FI89Rx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEBFC1F000D9;
	Mon, 21 Dec 2026 16:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869051;
	bh=TAMoV4gchUXx/ccrMlrLcUGzejJy3nGp5a6C51dqT8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=14FI89RxFmF2wehgjOTepXeA4DIQZDtOogiNVbGt2xc/s1pwapC93kJZLUbpeA1PO
	 rCJs1CLTF8fX4vtLAkmcGQy/bKsi+PCTZW1Pk2uw+ifHHH9S79PXM1ut95srLikAqC
	 7DuEURPiltg+dQJcyz4BPR+RSsyjuO6Xxxlw42lk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>
Subject: [PATCH 7.3 242/359] KVM: s390: Return proper error if kvm_s390_fixup_prefix() fails
Date: Mon, 21 Dec 2026 16:52:22 +0100
Message-ID: <20261221155111.683112782@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Claudio Imbrenda <imbrenda@linux.ibm.com>

commit 8a712e7615de15c014892bccd23de6a9d0ecfd54 upstream.

If kvm_s390_fixup_prefix() fails with a PIC code (positive value), do
not leak it to userspace. Instead, return -EFAULT.

This will probably kill the guest, but it's the only reasonable thing
to do if the prefix cannot be mapped, since the CPU can't run anymore.

Such an error is only possible if userspace does unwise things with its
memory mappings and/or memslots.

Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Janosch Frank <frankja@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/kvm/s390/s390.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -4351,7 +4351,7 @@ retry:
 		rc = kvm_s390_fixup_prefix(vcpu);
 		if (rc) {
 			kvm_make_request(KVM_REQ_REFRESH_GUEST_PREFIX, vcpu);
-			return rc;
+			return rc > 0 ? -EFAULT : rc;
 		}
 		goto retry;
 	}


