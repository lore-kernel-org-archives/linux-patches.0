Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386034;
	b=bhwIqKdig9h54JnK6XHXhMbELYbGrK17jNMNc7LSp3vLZG0uw4fm5DjYZgrkaZHTw6Ap
	 a/UvzOjhAnGQ1WRzwFCW1uNvGFBWyh8LKnq6rMMBTWQuFCKadKrLVIBqDX9ie8fxt3EO7
	 qYzEXoa2gvYh/vtcPyZLjqa17EM/4k+P7gMP3M5IvucltLjijEqtP7WXIAJV5teuTIp1E
	 /SYdznuFEHWAAB+/G6J+gFV1i+1kgxqJTS0aX2FbJvThlvM2Nw1bJ+7EtXDlhpM7w3/zp
	 Bk1aIeCfJwcAu59uEtJax3SBE8IrVGXvsZJNKGLbASVYp/kzzE41f18dSTiXzF7jP2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386034;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nKe/rr2zTmouwFy04vnvOF72T+wpnENtSGRaemhFuPg=;
	b=3WFhfH1YUOD63jZ+4ni+nv6e8Fq/KkeCt0rnXoXtshyZw9UZx1aezdd0y4QO79JJyEQQ
	 RG5n6JFCxMv1GXbEsIVfLpkLSfjeZX5x2eqcBUUFLXDI4zO/Mijpy+kna6oceU7kpLZeY
	 aCsQaxGKCt96MQdu2SUUvWqh0X7K0hv2IIA6t3fIXWbFR6TqXYIG8pyk8pMDu+N/3/WpS
	 BV2nH4aU7Gv9abuUNJn0AQSZA/+rcoMMvcjXcjVJ+tVnpbC2Hn/tCjhV64Knd/XwKz+br
	 fZjcsTlWWkCIB8rsDkqsvaUsg8pVNYC1vtAoVtS9/x1WHPP20MIty7k6dasGyWDZ3eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="A3+//FdJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EAF1606A322;
	Fri,  4 Dec 2026 12:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A3+//FdJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBD521F000C2;
	Fri,  4 Dec 2026 12:07:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386034;
	bh=nKe/rr2zTmouwFy04vnvOF72T+wpnENtSGRaemhFuPg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A3+//FdJDBgmiyiYs3jgdfTEAD7B6w30ao348D0mFY3KUOYMTiCuDB7Z6/uOA/cGW
	 lTmjpPFSmNDcmGFjFZOso0rg7wEqEZjBwytAievVlqmQ4xxrDWfY/GyagjGUfiU9R6
	 J1lARHK32APxAXPuHF1V+31uFESwm8K9qGRaAzJE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0797/1167] cpufreq: Introduce policy->boost_supported flag
Date: Fri,  4 Dec 2026 19:03:44 +0900
Message-ID: <20261204100722.884605174@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Viresh Kumar <viresh.kumar@linaro.org>

[ Upstream commit 1f7d1bab50e6ae517f8b6699e56d709d61ae13e5 ]

It is possible to have a scenario where not all cpufreq policies support
boost frequencies. And letting sysfs (or other parts of the kernel)
enable boost feature for that policy isn't correct.

Add a new flag, boost_supported, which will be set to true by the
cpufreq core only if the freq table contains valid boost frequencies.

Some cpufreq drivers though don't have boost frequencies in the
freq-table, they can set this flag from their ->init() callbacks.

Once all the drivers are updated to set the flag correctly, we can check
it before enabling boost feature for a policy.

Signed-off-by: Viresh Kumar <viresh.kumar@linaro.org>
Stable-dep-of: 75120f31aed0 ("cpufreq: Fix updates of cached resolved frequency and index")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/cpufreq/freq_table.c | 4 ++++
 include/linux/cpufreq.h      | 3 +++
 2 files changed, 7 insertions(+)

diff --git a/drivers/cpufreq/freq_table.c b/drivers/cpufreq/freq_table.c
index 94de089b14539..14584d0ba8530 100644
--- a/drivers/cpufreq/freq_table.c
+++ b/drivers/cpufreq/freq_table.c
@@ -367,6 +367,10 @@ int cpufreq_table_validate_and_sort(struct cpufreq_policy *policy)
 	if (ret)
 		return ret;
 
+	/* Driver's may have set this field already */
+	if (policy_has_boost_freq(policy))
+		policy->boost_supported = true;
+
 	return set_freq_table_sorted(policy);
 }
 
diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index 0bcd173db3355..7a74140d7aa8a 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -147,6 +147,9 @@ struct cpufreq_policy {
 	/* Per policy boost enabled flag. */
 	bool			boost_enabled;
 
+	/* Per policy boost supported flag. */
+	bool			boost_supported;
+
 	/* The policy has been suspended. */
 	bool			suspended;
 
-- 
2.53.0



