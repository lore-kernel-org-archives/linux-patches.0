Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868466;
	b=RKj0Ba0UW6M+gMBi+5MbJswqkZsthXM0dE1BflDFqKqxWJtWOdSi0lsdzwDU4ffA1KB8
	 ojYuPStURcIyYDNh8SpU8l1Rz/nmftauqLMUbPERN61cDxaMotss480rI7IEgGTvgxxEe
	 yE9UjmyQFaRj97Npg/rOVKZZ4Mz8OiYr+Rd3YTo4T5BASBu8TjyCVPQjdcXyQRWaCHQJK
	 8lOxDnfX+l2idCNZw1/fAJjecyoUHxGCycaZSBa2DSxMEclur9IXGIPMQZqL/jk6MoQKp
	 lVwZJuQyuUMCG5+szJHlU7VmY8Wech7Qia/eqkz3sH59J/RFOLtpojrmHMbPe8zTuZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868466;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lbONz57YwrntUkDy04VOKKkcaoaBALHvyIwymJcFfbw=;
	b=w7rcGhWFY79qavOmSkcNeG4E7ppJLRyVL34C3+WfX+nFyqaDgNt3CQJ3h6soVx1XWn4/
	 jsODEE1ZwCn+2/7HNqqimoRBBzFrQhM65APMgws2sxBIozTrbWLc2r9QYbFyH7fTyEMJC
	 +LEkOyE0p/peDV9yTFiDaJGcIqqncxctQ8t7CNQjT+rYGtNAiyM8on1zup2d8Pi/jvS91
	 jTK9iCf8d/g3syPD/yDYELTVh7lYyPjvQQmwgmRMlnAPKOpBK/xWUNZsmI14PT02OeKEr
	 8ZIVSLSdR99+6iVvUXjAmyTCbJzuRWuz9VAJH9L5FAkY7lU81QdKUkyMyLG2zoVxpaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bekH3B9q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16425606A333;
	Mon, 21 Dec 2026 15:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bekH3B9q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52A6D1F000DA;
	Mon, 21 Dec 2026 15:54:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868465;
	bh=lbONz57YwrntUkDy04VOKKkcaoaBALHvyIwymJcFfbw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bekH3B9qBXj0xZcV87Tpw1ECGuR7ndqMAuhnRZWE3ok7v17SHbH+TTlmCoZ9r4sEa
	 4PLN6k5REl/U3dld0BFpduDGd7Z83WMCph+TzszpNWOaVa0tLjePMvlkKybWXNPBKe
	 jo4SL7SVLSQhZIQY+fO3KvbZyU24bfE6FvUZu+PU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wang Yechao <wang.yechao255@zte.com.cn>,
	Jie Zhan <zhanjie9@hisilicon.com>,
	Sunil V L <sunilvl@oss.qualcomm.com>,
	Paul Walmsley <pjw@kernel.org>
Subject: [PATCH 7.3 001/359] ACPI: RISC-V: Fix false warning in cppc_read_ffh() for same-CPU reads
Date: Mon, 21 Dec 2026 16:48:21 +0100
Message-ID: <20261221155106.031891991@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Wang Yechao <wang.yechao255@zte.com.cn>

commit fcd035659daeeaafedb99942d59ba26104448b55 upstream.

Commit 997c021abc6e ("cpufreq: CPPC: Update FIE arch_freq_scale in
ticks for non-PCC regs") changed the CPPC Frequency Invariance Engine
to read AMU counters directly from the scheduler tick for non-PCC
register spaces (like FFH), instead of deferring to a kthread. This
means cppc_read_ffh() is now called with IRQs disabled from the tick
handler, triggering the warning.

This is the same fix as commit df6e4ab654dc ("arm64: topology: Fix
false warning in counters_read_on_cpu() for same-CPU reads").

Fixes: 997c021abc6e ("cpufreq: CPPC: Update FIE arch_freq_scale in ticks for non-PCC regs")
Signed-off-by: Wang Yechao <wang.yechao255@zte.com.cn>
Acked-by: Jie Zhan <zhanjie9@hisilicon.com>
Reviewed-by: Sunil V L <sunilvl@oss.qualcomm.com>
Link: https://patch.msgid.link/20260609192856874Y8AaPpKL5TnmbgiWI8DI3@zte.com.cn
[pjw@kernel.org: updated to apply; folded in fix from Nathan Chancellor]
Cc: stable@vger.kernel.org
Signed-off-by: Paul Walmsley <pjw@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/acpi/riscv/cppc.c | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/drivers/acpi/riscv/cppc.c b/drivers/acpi/riscv/cppc.c
index 74a5e484f809..f33724c1bb76 100644
--- a/drivers/acpi/riscv/cppc.c
+++ b/drivers/acpi/riscv/cppc.c
@@ -108,9 +108,17 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
 
 		data.reg = FFH_CPPC_SBI_REG(reg->address);
 
-		ret = smp_call_function_single(cpu, sbi_cppc_read, &data, 1);
-		if (ret)
-			return ret;
+		if (irqs_disabled()) {
+			if (WARN_ON_ONCE(cpu != smp_processor_id()))
+				return -EPERM;
+
+			sbi_cppc_read(&data);
+		} else {
+			ret = smp_call_function_single(cpu, sbi_cppc_read, &data, 1);
+			if (ret)
+				return ret;
+		}
+
 		if (data.ret.error)
 			return sbi_err_map_linux_errno(data.ret.error);
 
@@ -120,9 +128,17 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
 	} else if (FFH_CPPC_TYPE(reg->address) == FFH_CPPC_CSR) {
 		data.reg = FFH_CPPC_CSR_NUM(reg->address);
 
-		ret = smp_call_function_single(cpu, cppc_ffh_csr_read, &data, 1);
-		if (ret)
-			return ret;
+		if (irqs_disabled()) {
+			if (WARN_ON_ONCE(cpu != smp_processor_id()))
+				return -EPERM;
+
+			cppc_ffh_csr_read(&data);
+		} else {
+			ret = smp_call_function_single(cpu, cppc_ffh_csr_read, &data, 1);
+			if (ret)
+				return ret;
+		}
+
 		if (data.ret.error)
 			return data.ret.error;
 
-- 
2.56.1



