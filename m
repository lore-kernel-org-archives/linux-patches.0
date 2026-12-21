Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869773;
	b=zigKezTKIYluM5vD8PFe53leR2ey9Xo3Z9YoNP28Lmkpbg2xyd9ADpSKC4MLNj27NOYf
	 1pEaxS1j+vrOHD6yfxHEj+jPeS40B3bSSaUGzQY6edo9PKXqL9gGtcVuQSqYFGn/RzUhD
	 7g8EdmvcJ4S2cXbz6KNaXq8ykreW6qCG65LmQgjRRHsLLfOyXXtoKIlnOP/2jri44FQy7
	 IlkT23uqFVhtYSrqtpIsmp68NBkGmmiFHY+9J3RejwqiHnb9ENq6qn3ra3aWrq3zphCSU
	 3lqtFL5oe3cgbSlMvVUT8SkmZb7MKuQI9ExYmOOqHl4CxkFcvegjkyeo/vddQfcurug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869773;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=myja4jRqshwZvNLVv7QZk2qE1HWb3PU+n4u5JJdietE=;
	b=z5Ltv+6Q6xOMmAJjlxC+PSrrVnKlpB+4UGPfi+9lCoy5xw3RjaghDa5PnyqcqZSOu8pw
	 BvdTcHRrlUimiOsW1YFEpaXVSzmx/34p4nSdH1XZkzMZx90Sr5KIG6sjP44yUm7T1CC7f
	 6Y4elGu3VF1HkPBDrwDsQCgm3u4hTtT/i6aMM//ahDSgZckhwu/iWKxfNUk1PvKbVNMqL
	 7Hqp2TMzTGHAO/N8T85WAND070k7GVnRzmykZkTWw6ChgeB6ffX5ZKCT/Apevhb3BLX64
	 du88EP2hK5Jra4Ky//1J2jGzepAdDhyLBlUzmilauQPVLFb9n/fCjK5TC5Tq3oJiHUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wr2VMQhX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3783606A31A;
	Mon, 21 Dec 2026 16:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wr2VMQhX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51D911F000D9;
	Mon, 21 Dec 2026 16:16:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869772;
	bh=myja4jRqshwZvNLVv7QZk2qE1HWb3PU+n4u5JJdietE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wr2VMQhXZvWycZ2CVXqAIknnftwzxQeS5DFBT78LHkCPeYlzjshjZIJhlWiEsApsO
	 whrSA4Nc6la22U76X4Mqh5Z0VS+ow8396HEIqwbYMdmnN6ITLFY2j+bwFhpWjqWP+u
	 fUnj3Af7bT8/oTeyl36qycShfs0AQZ4wAsLvh6Zo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoyu Sun <shyliuli@aosc.io>,
	Hanlu Li <lihanlu@loongson.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 6.18 168/336] LoongArch: Handle faults when saving and restoring FTOP
Date: Mon, 21 Dec 2026 16:51:49 +0100
Message-ID: <20261221155107.243958772@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Hanlu Li <lihanlu@loongson.cn>

commit acd053391ad1e6bd87d83c61b86b390ef9deb113 upstream.

Haoyu Sun reported a kernel oops in _save_ftop_context() during signal
delivery on a Loongson-3B6000. The FTOP store to the user signal frame
runs with page faults disabled and has no exception table entry. The
corresponding load on sigreturn has the same problem.

Use the existing EX macro for both accesses so the helpers can return
-EFAULT to the signal code when the user access faults.

In a LoongArch KVM guest, a boot-time test observed -EFAULT from both
helpers. On the kernel with just this fix, all eight FTOP values were
saved and restored correctly across 64 signal deliveries.

Cc: stable@vger.kernel.org
Link: https://github.com/AOSC-Dev/aosc-os-abbs/issues/18594
Fixes: bd3c5798484a ("LoongArch: Add Loongson Binary Translation (LBT) extension support")
Reported-by: Haoyu Sun <shyliuli@aosc.io>
Signed-off-by: Hanlu Li <lihanlu@loongson.cn>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/loongarch/kernel/lbt.S |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/arch/loongarch/kernel/lbt.S
+++ b/arch/loongarch/kernel/lbt.S
@@ -118,7 +118,7 @@ EXPORT_SYMBOL_GPL(_restore_lbt_context)
  */
 SYM_FUNC_START(_save_ftop_context)
 	x86mftop	t1
-	st.w		t1, a0, 0
+	EX	st.w	t1, a0, 0
 	li.w		a0, 0			# success
 	jr		ra
 SYM_FUNC_END(_save_ftop_context)
@@ -128,7 +128,7 @@ EXPORT_SYMBOL_GPL(_save_ftop_context)
  * a0: ftop
  */
 SYM_FUNC_START(_restore_ftop_context)
-	ld.w		t1, a0, 0
+	EX	ld.w	t1, a0, 0
 	andi		t1, t1, 0x7
 	la.pcrel	a0, 1f
 	alsl.d		a0, t1, a0, 3


