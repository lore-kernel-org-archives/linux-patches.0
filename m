Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388351;
	b=WgiGBPH43cACF54eDY94xJar6h+YgLknIfmiUscOvcU/tc8jpVw+1wH+4Co0U6HnytY2
	 LEQhlFYaoAS7GuQIrOC/6yTe9CzO+C02WHBqKtRSOPVKjkzMkGQK+NkD7fLH7Pv5/vQnt
	 0nI+MMq4dBHM3BB3zExwehbiCoPLPHllBCD7ilJs22qDWOq2+NZ8ij82riFy3j60nLJSX
	 wEGl/hntt5N4FUzg5o7Np6Z8gu9Hl0ghmkurh3fvbbQHIbmR1WFPTqo05nTbykFWp0P2o
	 xbWQFA55dV+GSWivMNiFftHJpmBZA1WJqkSytmweTNJHI1Bx1LD6vUsl3uScW34vz8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388351;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t8gutcrjAZnF+icZa9rRTYynuNNlT9nr5HV51crdVRs=;
	b=ikRzovDIB02OI6xHR++UKMHJwHBqHf+S2csmvqe0Kdr+98swaZDsemPYz5K8TOeq0Up+
	 3OZsf4js5gaueL05rX5pzSYxbdgLoIZ9Yy5PovKHwvxo1RlNz+jppKRNoKRQlxzRWtAQ0
	 KjFX0vDDtobfqaHjd7i2d+rSw8o1hCNFEwAFxgBsBptMqPho8b928jIN4nbQ4lXRbEd5A
	 DF1qfB3CngzvFG2J8VWEdTH9/x8IbWAN1aPc7eND0dVhLI9Wlrdvg4f3kWHLhcIPiUyWa
	 RvISPFSlzw5w2HWmBb1WoF9H1yj+IO0WLwnZtZxORi+dGq6h6VYf1h6U3IPYPzm8Qhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ju2OYhcG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329D1606A337;
	Fri,  4 Dec 2026 12:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ju2OYhcG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 405451F00A26;
	Fri,  4 Dec 2026 12:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388350;
	bh=t8gutcrjAZnF+icZa9rRTYynuNNlT9nr5HV51crdVRs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ju2OYhcGBtHFijdWgYwSiLYc4IUXC1liJCEeqow2vymmN/U2mBOPPN4WSyAFaHblD
	 P8tkLmMRhhzy/IG5z1x4DUs16RNOi0ipQW2/5mSBgy6Rduge5REMCsbMMoXmbgKrMM
	 2QU6OP2e4/0r1Dj1C3qJlyhxxWBW2mJE+34bOlu0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikulas Patocka <mpatocka@redhat.com>
Subject: [PATCH 6.1 0578/1059] dm-thin: fix parsing of feature arguments
Date: Fri,  4 Dec 2026 19:01:49 +0900
Message-ID: <20261204100659.134340838@linuxfoundation.org>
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

From: Mikulas Patocka <mpatocka@redhat.com>

commit c557fa19a83efad1e20eb733df821b745a4589ff upstream.

"struct dm_arg _args" limits the number of arguments to 4, but there are
5 possible arguments that can be specified.

Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Assisted-by: Claude:claude-opus-5
Cc: stable@vger.kernel.org
Fixes: 787a996cb251 ("dm thin: add error_if_no_space feature")
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/md/dm-thin.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/md/dm-thin.c
+++ b/drivers/md/dm-thin.c
@@ -3130,7 +3130,7 @@ static int parse_pool_features(struct dm
 	const char *arg_name;
 
 	static const struct dm_arg _args[] = {
-		{0, 4, "Invalid number of pool feature arguments"},
+		{0, 5, "Invalid number of pool feature arguments"},
 	};
 
 	/*


