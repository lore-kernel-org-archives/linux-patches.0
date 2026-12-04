Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388482;
	b=W2pIdGFKGOs7Tfqj8UBF4RYyQ7g7Ja+Es53Zg32NTw20Wp0vnurLK/Rxybu13imkLn29
	 OE2APcR/B4Ub5NDlvA8weTY+pHSkjV/bBNyRTJLGLYG92XHN/R332X+eP/tioANoLeeSy
	 1VybW25/6P7nJT1FOZft/LY+HncgL6OH8dwyRvFkrTLDxW5lH9gh/UGIuLoarF45xZ2+J
	 /VXh9HHFyjEfT1bTQuNu97VRS3qEpqxuS6raHiuf1RZ2OIJYTj9dulUL3FxuJkkb7bVxr
	 Far1PwbOkko/0H537jK75toJXL8J3wr1kCe28NrbyKw9cq/UfHQt417Xr9SsT5ICXsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388482;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eom+vkcVueJlwSr0eI4OZt/4YLKJhKVlti1klo1HTLU=;
	b=j2xAPO37RVUxR32YPIfPKY76UAxS9/VG9MJvbUL7wVIJzqTG9thumwTyZQ1w2HpeKLPX
	 znBZMTOZ782QgEd0vYJl7/pzhOWv2JmFcNd4cohz1zc4pv5ATckbHCkrxPVF9CgOs4iUF
	 wDLaXJUSUzbeddfTFCFEsgqdofLVAbm2h3H+oucLgq7fDF7Zd/cAMqXnx6x69XHy3WStF
	 ku/9SiPyNemTwOZFrBPhsCwNSMKq4G8RvJnQlxnd+dIvKTxuiihEBC9iN8VWaiXov6dN4
	 BL3gvHxPllZ5hPUKk4YhcMFYeN59UxQqbhyPN2ePRdsMRP5cBtJ/G2kzItTyGVE+sVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F7TMiPMI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30759606A322;
	Fri,  4 Dec 2026 12:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F7TMiPMI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DC1A1F000C2;
	Fri,  4 Dec 2026 12:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388481;
	bh=eom+vkcVueJlwSr0eI4OZt/4YLKJhKVlti1klo1HTLU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F7TMiPMIFW1CL/9mZYaZxSW8osz90Zjr8k4HqtJSFt+BFqEsxS7nEHBjIe9MHJCaK
	 yU3WGp8teRh20yvd5PBwm3Jvjf+7L86hUoQIKPp5bZ48SCHlFt2ym6c5GNJ1w3ejXl
	 s7qabnDaDmq2YelbE0+ZFZn8Eg7C/HI7NuHz1Sdk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Semyon Maryasin <simeon@maryasin.name>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH 6.1 0633/1059] iio: hid-sensors: fix fractional part for unit exponents -7 and -8
Date: Fri,  4 Dec 2026 19:02:44 +0900
Message-ID: <20261204100700.482440016@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>

commit 79c8dffd84e9784ec05bea68dbe5e71f7ec9941a upstream.

split_micro_fraction() scales the remainder to micro units by
multiplying it by 10^(6 - exp). The unit exponent of a HID field goes
down to -8, so exp can be 7 or 8 here. Then the argument of int_pow()
is negative, which the unsigned parameter turns into a huge power of
ten: 0 modulo 2^64. As a result, the fractional part of a value read
from the hysteresis attributes is always reported as 0.

Divide by 10^(exp - 6) in these two cases. This matches the reverse
conversion in convert_to_vtf_format().

Fixes: 73c6768b710a ("iio: hid-sensors: Common attribute and trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Tested-by: Semyon Maryasin <simeon@maryasin.name>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/iio/common/hid-sensors/hid-sensor-attributes.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/drivers/iio/common/hid-sensors/hid-sensor-attributes.c
+++ b/drivers/iio/common/hid-sensors/hid-sensor-attributes.c
@@ -95,9 +95,14 @@ static void simple_div(int dividend, int
 static void split_micro_fraction(unsigned int no, int exp, int *val1, int *val2)
 {
 	int divisor = int_pow(10, exp);
+	unsigned int rem;
 
 	*val1 = no / divisor;
-	*val2 = no % divisor * int_pow(10, 6 - exp);
+	rem = no % divisor;
+	if (exp > 6)
+		*val2 = rem / (unsigned int)int_pow(10, exp - 6);
+	else
+		*val2 = rem * int_pow(10, 6 - exp);
 }
 
 /*


