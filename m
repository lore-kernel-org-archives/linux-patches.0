Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917995;
	b=PuKTwaOze0uWsXQlZROfEMg1BdF9VS7Eryq3Q8cZBC29cP1d8Y5so544blRSUvy05zWR
	 awbHn0rbaXtq7yv/TENomT1d841uguCclVtj3DYw0Mjkcyhk0RrcbPjNpfWC2eJb535c2
	 UTsYUD+ppkYwUCNYkn3Hn61GBdURJaA9i/rkGLlr62/2CIavjolwfuhkxaqXKgJlVEWQp
	 swlbn9Yn/dBQwMSDQx/Rjs8EYMp4ulOg+vJwfC3cOY1rQ6BvXeP7YA9DR0RXFCqkK+7g8
	 yOmIC7lmBYkVx/a90FXY83uYWnRXjKy1ESInt3g1UHrmqKHZZ6chvRAn+U79bKzmQ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917995;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jzy4XI2nm7XCBD6vLTibVc5Mr6RiRaYn12pdKCQ4JwY=;
	b=rBDOKER6LFFvzf4DL3eQxONsAMbyKxJWwu6HBJMyLoKAGaJr0JCfeJhlxSsf4I2+dc6B
	 ye6whIbolsXyLgDLh35KuVtUH6tuZapIKjJl5m5cWfcQIMiyF5gvF/boK6o7M1tKMqlPk
	 bWeqqRyRdPSzH0BJVlS4XKiBWo3Tu1gigsBbF0GOIoG92ld4FHY1JsjrOW/IPp2IFrYI6
	 UZQDKVCVCaGo2aZ5Q6RSfuZdBntvPZbQ2AKcoACYK6M3A/7Ut8DAt7pvnV9DQDxmQ7Njc
	 HhWac8F+qPF9JlrxlufaerjuDPqOQv08AAGKLL2frMjWiunH3yOm+258XCt1mo0UEUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YdKXtDrK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FF6606A33C;
	Thu, 10 Dec 2026 15:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YdKXtDrK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7D571F00936;
	Thu, 10 Dec 2026 15:53:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917994;
	bh=jzy4XI2nm7XCBD6vLTibVc5Mr6RiRaYn12pdKCQ4JwY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YdKXtDrKsAnxiA3eSTUj6MLVyEXOByHrjkV5x5YL6/CHLh7LqGpAMym8JsLEx3/bJ
	 0oxoR97pPR9nqh6npoS1nzpY3O/wixJal4G2arbKO3xwfbXl/4itvE4IZogP/scziF
	 J+GUrHa/BuZ/cIUlWkeGaIrFVFFWu+FStZrL/4rY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Yang <mmyangfl@gmail.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1 426/443] dt-bindings: watchdog: arm,sp805: reference the PrimeCell binding
Date: Thu, 10 Dec 2026 14:40:29 +0100
Message-ID: <20261210134031.395933248@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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


