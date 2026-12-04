Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389256;
	b=aMdbTcw97ANAkBl23BY33mI2yj2hiSwUa6avxH5eX6n9x9JP9a6dlGugPXQ869M305V3
	 gGcSfHpRAeQ+egLTlS/6x1Hf7NGOBujCs5dDz6Ga5fzCywcGg1KZjYO3yOun9O9i92QIb
	 ARe4h72Lab3xYQDl7echxnEx6KbehAj8Hj3ogCWum0Sx84CAqc1pIrmflqhxS+6JPGbfv
	 Ntf2D5gUmwbAdwc8Wa8xz8oB0fm1dwUzzwNw81X0ZnCq6xC7rQU0MG6UwvAuwVP2JMJnp
	 zZXdGmEnQMge8ri8uR/NHDcxTlJBH4iSi2e7V67dVYPCAuDj6pESwJhKxM481EPsApA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389256;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xHpPUdjecSjHRmHzuGsS5pPHc/jZ6NskyVo+Txx234o=;
	b=xW5KFKR6Oe+bbeGSnqDG0tPSYCY6htrEPy3uqmiiOy6YatdYvP6fVq6xeDAktFRKUhAD
	 nRJ+yood/QT0bf04pULwg4C91+7FfL9pYm9zslhuE5YNd/nbLhj7FdJ9r3GvFMD4Wdoph
	 QsHf6ftAmkQqz9LxGNUUkNNu+wbkPwSUVdzLJ4lMq5IoKR1fqbX1vLSnqtKU+JjDOpfwP
	 KQnaarZZ2C+NjhstRe4FjAkvA6qnsERN32uWk6iBLmwc0n43XXhoovae8phwxyXZ4CddG
	 Xp9wzD2RRbZfod8IZBpdR4CKTsA/KeTLMMsupJK3ctIkpasxPUSJLg6HdbYvl9OnkIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pq5Jnvp1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF51606A322;
	Fri,  4 Dec 2026 13:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pq5Jnvp1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 117501F000C2;
	Fri,  4 Dec 2026 13:00:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389255;
	bh=xHpPUdjecSjHRmHzuGsS5pPHc/jZ6NskyVo+Txx234o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pq5Jnvp1kG3sMXHTWUrT4VlZf0DRwV8x8iuMYldcEjKV9SN8W1ff+FDVyecyu/Lgw
	 oyByk3k+bV1p4YUt7OXQ56R6MAS/VZf9t6F3E8WuUZJO/BDdiE+cK6b5KKnO/nCJkw
	 2iZfVdSh13DJhnCKbskSO+Y/moGX5Q+x33qsUkjw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sumit Gupta <sumitg@nvidia.com>,
	Christian Loehle <christian.loehle@arm.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH 6.1 0923/1059] cpufreq: CPPC: Set CPPC Enable register in cpu_init()
Date: Fri,  4 Dec 2026 19:07:34 +0900
Message-ID: <20261204100707.933653193@linuxfoundation.org>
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

From: Sumit Gupta <sumitg@nvidia.com>

commit 7cca01c39cc89f6ef39079484d26b6d99287a610 upstream.

As per ACPI 6.x s8.4.6.1.4 (CPPC Enable Register):

  "If supported by the platform, OSPM writes a one to this register
   to enable CPPC on this processor. If not implemented, OSPM assumes
   the platform always has CPPC enabled."

The driver never writes this register. CPPC therefore stays disabled
on platforms such as NVIDIA GB10 that wait for OSPM to enable it.

Call cppc_set_enable() in cppc_cpufreq_cpu_init(). Fail init if
enabling CPPC fails. If init fails after CPPC is enabled, disable it
again. The register is optional, so -EOPNOTSUPP is not an error.

Fixes: 5477fb3bd1e8 ("ACPI / CPPC: Add a CPUFreq driver for use with CPPC")
Cc: All applicable <stable@vger.kernel.org> # ab482f1bac6b "ACPI: CPPC: Refactor register value get and set ABIs"
Signed-off-by: Sumit Gupta <sumitg@nvidia.com>
Reviewed-by: Christian Loehle <christian.loehle@arm.com>
[ rjw: Subject tweak ]
Link: https://patch.msgid.link/20261110101246.3665797-1-sumitg@nvidia.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/cpufreq/cppc_cpufreq.c |   14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

--- a/drivers/cpufreq/cppc_cpufreq.c
+++ b/drivers/cpufreq/cppc_cpufreq.c
@@ -669,7 +669,17 @@ static int cppc_cpufreq_cpu_init(struct
 		pr_debug("Unsupported CPU co-ord type: %d\n",
 			 policy->shared_type);
 		ret = -EFAULT;
-		goto out;
+		goto out_put;
+	}
+
+	/*
+	 * Enable CPPC. The Enable register is optional - some platforms
+	 * may not support it.
+	 */
+	ret = cppc_set_enable(cpu, true);
+	if (ret && ret != -EOPNOTSUPP) {
+		pr_err("Failed to enable CPPC for CPU%u (%d)\n", cpu, ret);
+		goto out_put;
 	}
 
 	policy->fast_switch_possible = cppc_allow_fast_switch();
@@ -697,6 +707,8 @@ static int cppc_cpufreq_cpu_init(struct
 	return 0;
 
 out:
+	cppc_set_enable(cpu, false);
+out_put:
 	cppc_cpufreq_put_cpu_data(policy);
 	return ret;
 }


