Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916812;
	b=NN0HwetJwzaX7MlRaOBFSYvQDSsMr1xV84ngqR5j9pu6TEsOSkEH2MvtAcRqz9EfjuXT
	 k0aekWgYrtuabidVOzNpi1SbHfHsHSk+NXFQyq0Zu7ft+8N+cK9MS8ldUM7xsrWp41PFT
	 yCWsAsEEHYHwDVyWBn1qGhQJhfjwr7Czo0unPwrNMhN9Tt4qeb/whiCKYMnZqKvNBRiCo
	 0RYqGlZNOVBRwlms67xiclYL6U5VIPzX+13RN1I66bV5zLTNqybqnBOshJ+sVFfz2PNTV
	 fq2sUn55otDhWlisH3z0CWXt9PdNA/sWyuQes7sa4Pfk0ZOEA0AJpBNLVMrlaL761SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916812;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rKPlWTu7va/TSbiaG5xlAkRjyfOicPWC1PiwMi7O0nA=;
	b=0mY91wEFp8IAFLSs8+mGfy9dq6r22F26+1BeQC3f44GrqaDSTCNQyfSFveYWj9laki6a
	 8A0aS93vxoypdFpH8rLkWbsCx+lhqmiVFfKFw6m4ejxuYDy+Wt3Hx4loCZmq73/sYOqcb
	 4by4RcOqj6fu2/DGnzJ5sinA7fmLFJc1jQ+yjo6ENO5ws8Sew9Fl3nFn/pkZsHFthdWXx
	 YNjR1CGry1KYZlCrJmCUqsBneHMTG9XPKoy/MjQOYI5JEZLzPdLsnD4oFO+wEwOZDQKnB
	 mNMMEX3Vlgc9VkuzSbIvTfxcrdlJ6DkYMVIdbqVN4jmRBYpRCiRnoeFV8O4UI2kYfBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zPZLdS3O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36C3606A31D;
	Thu, 10 Dec 2026 15:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zPZLdS3O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FC011F0092B;
	Thu, 10 Dec 2026 15:33:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916812;
	bh=rKPlWTu7va/TSbiaG5xlAkRjyfOicPWC1PiwMi7O0nA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zPZLdS3OhgQOa3CENPwgqTs2uhNAMd39wkHQ/OkYVYrTxTvGNSXxoWEAC0cG2NPb2
	 Hx3TrskFsWzbWOVBwNwAaiVWlUgIvDh3UTaPrbFsek212kQsWZrHnfcxjgCZrgjbpP
	 4XB7lL8OOeSXBUwUPbyKJbWZRDkS7R2V5fKjjW+s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Yang <mmyangfl@gmail.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 482/502] dt-bindings: watchdog: arm,sp805: reference the PrimeCell binding
Date: Thu, 10 Dec 2026 14:40:30 +0100
Message-ID: <20261210134035.897562262@linuxfoundation.org>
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

From: David Yang <mmyangfl@gmail.com>

commit 4aa6ef16095644ecd8ece085384ea65543867dca upstream.

Unlike the other PrimeCell bindings, the binding ends in
unevaluatedProperties: false without referencing
/schemas/arm/primecell.yaml#, so arm,primecell-periphid is not an
evaluated property on an arm,sp805 node. Two nodes in the tree carry
that property regardless -- watchdog@a2c000 in hisi-x5hd2.dtsi and
watchdog@8000 in mps2.dtsi.

`make CHECK_DTBS=y`:

  watchdog@a2c000 (arm,sp805): Unevaluated properties are not allowed
  ('arm,primecell-periphid' was unexpected)

Add the reference so the property becomes evaluable; both nodes then
validate.

Fixes: 73d3e43f9813 ("dt-bindings: watchdog: sp-805: Convert to Json-schema")
Cc: stable@vger.kernel.org
Signed-off-by: David Yang <mmyangfl@gmail.com>
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Link: https://patch.msgid.link/20261114184257.535546-1-mmyangfl@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 Documentation/devicetree/bindings/watchdog/arm,sp805.yaml |    1 +
 1 file changed, 1 insertion(+)

--- a/Documentation/devicetree/bindings/watchdog/arm,sp805.yaml
+++ b/Documentation/devicetree/bindings/watchdog/arm,sp805.yaml
@@ -16,6 +16,7 @@ description: |+
 
 allOf:
   - $ref: /schemas/watchdog/watchdog.yaml#
+  - $ref: /schemas/arm/primecell.yaml#
 
 # Need a custom select here or 'arm,primecell' will match on lots of nodes
 select:


