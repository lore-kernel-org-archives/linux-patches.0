Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913633;
	b=WAFpKxnLAhDCHTNwxNQjC02uIKhYZH8onjTK+OL13UatjJUCN0+1KosFXRJbv/LqHBMe
	 OaSKcL+VRUaIHspt7bRamhxr6PpJ29vhCopK8i8M7BGNVssSesAqANpTYOeFeAtr3jM2A
	 HB4cz7p82FUjMclCdmmmgPsnagqK8E0M2oaSYgeqF6UeiTcUnqJ1COvn/5hR/ZDLajKuQ
	 CXZjUSsTspO/tKpkB8GU6hUQYDxNiTZEv2IgDwd7emmNHJhMIauY8X5FbhqeFXB+5Xuvx
	 nuhfMF4rQD9H0hH/R4DzrU+sEXGBGn1ubvrgYxuD604hi4e0ZN0/Gd499EZd/8B3GMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913633;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9SIYS882JeWrXkh/tgNn118wHN5wuWJ1EC10jt7YSI0=;
	b=FZdKbKjssbeuXut9wRvMrL1o15Vr9dY+lKP8PZCN/f4tV6sfEs6oCnpgOubPbJ5NUny/
	 +zXEA7YSvq9mCPVNVW9gkn2I4YsaIQz+P9ZGUov56wYV/1A9b/l/cwKznAmJV/uWE4zDM
	 JD6Q3p14EMBm2rmAOCW3OOD8KGZ09uyUuKbJMuwCfenwWm5ldDCTv4lk9c6KRBHzy+9v9
	 2RijkG9XoFgOCTpxXLkGGUm4IgaLmQVB3nq09h7TuOc4k5SRmDWbrb51KsE2767pGMQm0
	 CNHCgzHXSpDRfjVm1kTpSIPOLl0rww19SeILn2FGujt9onz20QJaCDQDCoCZp1V8Q2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="LWEQ5/a8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F37D606A31A;
	Thu, 10 Dec 2026 14:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LWEQ5/a8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A3291F0092B;
	Thu, 10 Dec 2026 14:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913632;
	bh=9SIYS882JeWrXkh/tgNn118wHN5wuWJ1EC10jt7YSI0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LWEQ5/a8A2IrjJbqlZIaqKp2luV79no8tqF5revTJ13VGNAKgEOBzqcDNg5OnI4N7
	 JfWgvvRMJt+EJ4UBMj1F61/6M9XCfgmcpgpI1us8ZzNQ69vlA9ImB/Z/tMH2qhezK2
	 LtiMqiwUNOB6Sw3uuIl7P9Lqd4BBdMC7pH2PiWpY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Yang <mmyangfl@gmail.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 559/588] dt-bindings: watchdog: arm,sp805: reference the PrimeCell binding
Date: Thu, 10 Dec 2026 14:40:31 +0100
Message-ID: <20261210134046.081212066@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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


