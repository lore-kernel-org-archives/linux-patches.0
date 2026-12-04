Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381186;
	b=JTnqm6xCaEjsmcLZfWPDPOTEu2h4bnAphlIqm7/9hMUzcJBUhOxaghaR1PxIUJMAT2rF
	 pramguN+YDnja4De9lbpaDXLBkUAC1E1MYw1fwDo/CS7Ec4fsbEagfsqekbMqKUN4rZgW
	 P4YUOuAXsSR/bMp3mHJNe424+4x59gib/09edzdfSCfMLI1/SV0wiJpNgHZCWEDlC1ejx
	 P/2tF9ERJRe/9mJCO6vNxJSrDGtsORov7/7dbeVRbM1F/liq6qEmdKp8CPnWBYaMzZxuJ
	 L6tmJ4WoucfW7RatU2Q8cVt+FnXQ7vsV1sz3I5vHU7fCWgk+c2xiOgrHkBzjga8IW4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381186;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k8Kv9cp54JT31yIbMGpWVmB/v4yvWbREwfOaI0D6TwQ=;
	b=n0ZTIASQ67nIG6bf7N1hoG7bMLMzaUb1xl/lRqynvk6qvKB5GZAPWeQMN7cwC8m/dxzE
	 ivEUtXfQJmNpCZHsz/k+Iwd1BxA3azZXY4IsrLJUI4h+b3spgVtKPjEaJ7m7Ml1KRH4ZS
	 +czbn90E6tCxaY5Fe48jtMuefKHi0OlP/QDRXib96up8G4W/WpoIhTkac84abKkV4oMyZ
	 onv1YHL1CISWfeA7bSQbrwPwjDx7dG7OP/9P5pe517Xw2gkKAhWte66VvuF8nl7kixzcN
	 tE5KFiYkXM1Kc71vXGB31GqySqp7n5D0CIwGjawjfxNAJiPpJhhuY5U/yjkqOGZUc/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YBxIf2rJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F08F606A334;
	Fri,  4 Dec 2026 10:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YBxIf2rJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79A1A1F000CE;
	Fri,  4 Dec 2026 10:46:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381185;
	bh=k8Kv9cp54JT31yIbMGpWVmB/v4yvWbREwfOaI0D6TwQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YBxIf2rJWwmtH50EJV6gRUq6FFsFJ/uDCYGS5UfGpQ/VnzhiFmMRK02zCr0OupXhJ
	 uIPbn17NpSwn6mKR7nlpFQ3kRET7OMVlqNb13OYrKxjXoNjpiN8iKL8AShU7e/NZCk
	 0dx7a7y259nrgiJ02s0uX9jnHZ+IO3xNciKXVrys=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Aveline Noir <jm5905938@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Wang Xiaolei <xiaoleiwangxiaolei@gmail.com>
Subject: [PATCH 7.3 596/742] selftests/damon/sysfs_memcg_path_leak: define ksft_skip
Date: Fri,  4 Dec 2026 19:07:40 +0900
Message-ID: <20261204100650.955652345@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: SJ Park <sj@kernel.org>

commit c8c47f4072bdcff783cedd5a8565242a212af058 upstream.

sysfs_memcg_path_leak test uses $ksft_skip without defining it.  As a
result, the test is marked as passed while it was skipped, like below.

    $ ./sysfs_memcg_path_leak.sh
    Run as root
    $ echo $?
    0

Users who run the test could therefore wrongly believe the test was run
and passed while it was skipped.

Define the value at the beginning of the test.  After this patch, the
exit code reflects the skip.

    $ ./sysfs_memcg_path_leak.sh
    Run as root
    $ echo $?
    4

Link: https://lore.kernel.org/20261102144627.88843-4-sj@kernel.org
Fixes: dfa3cf0bc018 ("selftets/damon: add a test for memcg_path leak")
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-a0456336-0608-4fec-ac22-0ee61d1d6a91
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Tested-by: Aveline Noir <jm5905938@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Wang Xiaolei <xiaoleiwangxiaolei@gmail.com>
Cc: <stable@vger.kernel.org> # 6.17.x
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 tools/testing/selftests/damon/sysfs_memcg_path_leak.sh |    3 +++
 1 file changed, 3 insertions(+)

--- a/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh
+++ b/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh
@@ -1,6 +1,9 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
 
+# Kselftest framework requirement - SKIP code is 4.
+ksft_skip=4
+
 if [ $EUID -ne 0 ]
 then
 	echo "Run as root"


