Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915272;
	b=j9kE38j9nPpfDWPyMk1CBaJjdrMYVhkbI9lFY85nK1ZeIK6j5ts5yjvHKRsWPh06e183
	 jDCxud//HgJNqI7Gqb2/YOvvZrGrIRRXp+/beM4PfsO1pf8C+eztyzWMLeNzghy7jUf2/
	 Fa0dj28TOy7hnek+uy/f6d3HW4DV2xL2yPogeDSOdaKz1YDXISyEfeqMZGcbDN+j0k0bz
	 NzcOLMcd2c/TlTCqHgYsVoZfi2bW5E30QARL+jVf3FgFV7OUQWjFcTB+YdIqI1sgHIzhp
	 U0nhHOxoG4WbLxnOpduAAwIemjEtl7qYzaYQOd91j3VlSeE3huyFo/e2NnwZZrP0L3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915272;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jb/Cq/JgcKZFu8Ap1QUjuevaCnglAXxsGLYPtJLqy4A=;
	b=qhhNAZDPPdCnDqOjlbyze/TmbA14ddLFkAoxSZ6fwByfbpRUJTkIcNDvETUib7iJF2A1
	 rFlnUoW08ydZfywIExB2CaoyJkhBbHmbOWlhYsatCd46IrJzfLHifokm1CgGOhL6duCAk
	 PjFQ2Z8KeWgQY/rECsWkLVR6EkIMzMwLPp6EGtN4JVWsHrPAxqRMJZOTMBMeBkEsXVQEy
	 /xIHqffcEJS7/N1iQravlz0Ii9pKGpD8GYnFdQ22RlnuW32/9vdTRl9Y92Wp0NSnn9rco
	 YsvjcMRNC1ZGxVJ7/H+PKMJOOIyVmiYeS7CwLbmC9oS19hynfIFRxp2nL5XAfbgaWhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1KcFKbxT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE1C606A31D;
	Thu, 10 Dec 2026 15:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1KcFKbxT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 977F11F00936;
	Thu, 10 Dec 2026 15:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915272;
	bh=Jb/Cq/JgcKZFu8Ap1QUjuevaCnglAXxsGLYPtJLqy4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1KcFKbxTDtTr8z0pkgwYdjN78PhzQrCApiA71Sm+AKNj2ImM4QsZzdg+HrIUXt3lE
	 zwBQxWGBQNWwBgHO639KpUod3mJBjQMOp1GNEc8DRzCMnChyFkbKJFE4RAdIqj7Ije
	 je8GBYHynFWvSCwFPWmPBUmU5nc6iQFLnXbeqqXc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Yang <mmyangfl@gmail.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 565/592] dt-bindings: watchdog: arm,sp805: reference the PrimeCell binding
Date: Thu, 10 Dec 2026 14:40:36 +0100
Message-ID: <20261210134046.473410860@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


