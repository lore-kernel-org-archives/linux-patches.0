Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911468;
	b=UhN/k+hVL3jSq0B4HDF8lNYn+42bbUCk5Z5nUpjHzojcBQ7mImHMelvIP4Hh4YuNZ3uc
	 kUtY175TcuOSVKgLFTUfqxfLlxYht41RwxPBwbYYpwEMzhAV1CPKRjGOBei4yf1dAYac8
	 OcUU60sRC5mDkBSi+p7YWAxcr6q6MDA+uosKs0AtgNLdQJXO8OUJJHN7yxohDB/ihyFYI
	 l+GJMB37pHoQmf2/WYFtcBLtmekHLXvZZUq+8B0DeWTtMNCfuj2iF7kYFxBIP5qH40OzZ
	 qSSPKVqmAsrpSRNeD3AgrfbS2MBZeufmiuyB91a+wmtwN4oBLcnq6SZpXiU1b0wNo4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WL/q8Z/LMX9UnrnB8+czcJIjMfNu0ALVDR+YA+tOvkY=;
	b=vptpXkedp3h67S9akokmv7OUqbOVB2QZL5VZ312VPP2Pw7aDT3gUt+WLtkapuCjP5y9z
	 HLL8cLKqMP/SaJVgstz0VmjwY41AxsfsriATYMOHmVk+5jUogFifYaaR3tqKNJhN7Qud+
	 XZjF0jdjo+n9L4Aui0Uz3RHBzdZW5ATUtjX5V3MDvO0OUxCXMXpIIS9uJ5HZ0ZK/FGWkl
	 Sy3j25ple4/7E4zTRYeqgiTQWZLPzjYP3yTpfF2BnaafUccFlGoo8R/p2QMB6wGnK076G
	 OmtMZfHRFvFGgmhcK9SGuLTb/fjif+kvEz5HcWvlklTH8y92tb6mFZHYJpT2FfD1tOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="QMgRt/PO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38438606A329;
	Thu, 10 Dec 2026 14:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QMgRt/PO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40F031F0092B;
	Thu, 10 Dec 2026 14:04:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911467;
	bh=WL/q8Z/LMX9UnrnB8+czcJIjMfNu0ALVDR+YA+tOvkY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QMgRt/POgWJhTA4mGcXGT0YDSXbyQ6kWPIy2xyK24UN1o7Go/g+If3FrBjULQ94sJ
	 k3e9HnbkTxrE3xE5wHHLfEegz0Lgr8N7xtcibQv39xzaIAWB3EC8sPOleTfuiCq3YA
	 EJ82EnNhEL1ACf3OjHV4D+6jPpRE3dWrvBZ71a4Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Yang <mmyangfl@gmail.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 476/509] dt-bindings: watchdog: arm,sp805: reference the PrimeCell binding
Date: Thu, 10 Dec 2026 14:40:23 +0100
Message-ID: <20261210134035.982752998@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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


