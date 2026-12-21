Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869066;
	b=i7zWQNl//9qNp745CevRZjg3hBwuRcamfkhgwgRJJAT5S1QwiAvuOerpe0in7+iw1ydA
	 b5E/Iw4iEX1sntAmJ1LzxEIn/hkbIwKAM68EXFwrXLVwE7JVsQyf3MZlek21F/3MMmkDG
	 I2AybqFqjSMJQAV4PEP+tQzO3+xHEmsd1vLEXugdfvcAIJqPmCFb6h9IhX6EurqAf4cdY
	 bYE6BE4sJl9OnMBpiPzsKfh/3uPSwnKH/cC2zAJ2VoQj5b7X0/yANNHSYN2Ig5xueWoYq
	 paoMWA89aQhtgVhRbDfc+BKz+imjQ4xbhHhYTG0dvB+zpTtMsuitgvrrj+aU8k2W4jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869066;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ghlI+1DU6dwXAkeQRAb8MSuvWHcoRBF4/vNA99zkkEs=;
	b=0IjJlozqfOGe7D82c1H0RrbZKIXDvtCjMAZJ2/NNB6TXeLnGK2DJ+7WxgVWxGbHoB7h9
	 no7iplOIg15FfLjipZvtcVPoIDqDeyYVBqBU7VpAjQl+th9Hglchmx27C++E37owqTiRK
	 0pL1V1q+kG4VXKFfMnWHW5gglUnHGHaOLgflCF+yJ8Qw0KOSAKi0CmX8LwPs5SRUY9ADV
	 XecYbI3mXW8e3W2CxW6VAxlnHRbpJBVXlags0xb3QRCL3qhO+f94ny0RolzajiqJMHvuN
	 YFCkA/b0upadP3FJ+LGloTsF/+OcXA2Ty6MFR+pOyTIYL50zlbhfHfT19BRxBtL9+bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="G/Cof8i/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1943606A31A;
	Mon, 21 Dec 2026 16:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G/Cof8i/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEC871F000DA;
	Mon, 21 Dec 2026 16:04:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869066;
	bh=ghlI+1DU6dwXAkeQRAb8MSuvWHcoRBF4/vNA99zkkEs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G/Cof8i/+QoU0tS549inPVDmZ21TFADyKQ16vQmhKY6hV0rwkRRWukxYPB2qbeBiB
	 XdU1DuKYVnvOxRSPtauBn7JFCIlTouCauAPtVt+Pvt4WPNIArHSKeZKP7Hiovogge0
	 wPHna24/4zwbR6QftQrZ4vyPvjNoHkVkvVSFoemc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dan Carpenter <dan@pereq.eu>,
	Marc Zyngier <maz@kernel.org>
Subject: [PATCH 7.3 221/359] KVM: arm64: Fix fault reporting when the walk configuration is invalid
Date: Mon, 21 Dec 2026 16:52:01 +0100
Message-ID: <20261221155111.196686107@linuxfoundation.org>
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

From: Marc Zyngier <maz@kernel.org>

commit 2382d7e472c1a354e7f893707850dbc351ad6350 upstream.

In all cases where the parameters defining a walk are invalid, the
reported fault is at level 0, and just 0. The start level is never used.

Fix the nonsense introduced by dabf9f73fed86 ("KVM: arm64: Report faults
from S1 walk setup at the expected start level") and stick to 0.

Reported-by: Dan Carpenter <dan@pereq.eu>
Link: https://lore.kernel.org/r/awk7z5-ZlzQDqfcz@stanley.mountain
Fixes: dabf9f73fed86 ("KVM: arm64: Report faults from S1 walk setup at the expected start level")
Signed-off-by: Marc Zyngier <maz@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/kvm/at.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -422,8 +422,8 @@ addrsz:
 	return -EFAULT;
 
 transfault:
-	/* Translation Fault on start level */
-	fail_s1_walk(wr, ESR_ELx_FSC_FAULT_L(wi->sl), false);
+	/* Translation Fault on level 0 */
+	fail_s1_walk(wr, ESR_ELx_FSC_FAULT_L(0), false);
 	return -EFAULT;
 }
 


