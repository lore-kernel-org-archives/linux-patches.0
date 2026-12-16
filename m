Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442354;
	b=0+1K8Aoa5BTb6PV8Tnb19n4+3fcay53GHCQQ9lbV8xAxUUkWjRMyPaAh8gxYyRyx0na7
	 1SK+e+axQ62yXM6ff2sSxkpZ8XSWQD0kl0hG8OrhZkQhlQH35xXZ9aUH3t4omu3tI5g4B
	 qlRcSs9AJyz3CTfTkEBRMMGKfTAEZaV+I1aAOYy5zVydM/dkZFfa37+PE0kl+P6CVTFnE
	 HRBDnjl7TQdlSGvRSaI7u+HxwF5ofnUSR8n42gmgmAxGSYrw3wkWmO/MKvyObaQfAiZap
	 0Gcxhmai5iOAzFva+eSuu8PVBoPPHoJkamR7EMXSAWUWaoYs6BEIWSiPrUjEUd8nA3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442354;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pSBQfT1lqiyRcYuSloedeN5C2yZgmzEDDZppyWhYFoM=;
	b=0KS36/dMrk+3ptNXw25XohQtM6pvbWkVsbcUYF3avpdIz8LMpv6c063nCAtlpXklAFVy
	 Dd+1NM7xoK7t66beJ0vsnUa0xA7MFClfb1uoBfy1/Gg3H0z7aGKE61AFqGEgF3FZgRZ/c
	 1XpxhKthODJTTet/Uh4AYARxFVfgtbco9/8ety7XyIi/vcHnWJ5MPnZbPF7CgnPSjzhVx
	 gK9aAAdlHZH9CpZC+00XQ1RJDWVdfi5qY/rT1b34In/zyLbnskJ0aO9kW3TRvDPXme/6n
	 cLfMjLxkMQwgTy6FKAuW25kCUkARDZd+4nSEBwddwqdLQskmAKcrFPr07r0xy73PncA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="t/xOkvV6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F86606A31D;
	Wed, 16 Dec 2026 17:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t/xOkvV6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7EF61F00936;
	Wed, 16 Dec 2026 17:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442354;
	bh=pSBQfT1lqiyRcYuSloedeN5C2yZgmzEDDZppyWhYFoM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=t/xOkvV6MV8YTlD6+rka2iKBfKv5wxDdL282cD5ek0WAnfGi+XxwYEk4yblX4Y5F3
	 ZILF6kPUUMm8ufb03LA7X7vnUYrkRoN5ctmT+a7tBNXvpqCe6TlRXoyrYCiOabJqfP
	 hf0kI7PtgIWZ2sOhGiBN4zia9/Y55iXP/nzakU+M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Usama Arif <usama.arif@linux.dev>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 6.12 717/747] perf/core: Dont let BPF programs read an uninitialized sample address
Date: Wed, 16 Dec 2026 15:53:07 +0100
Message-ID: <20261216145324.547970475@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Usama Arif <usama.arif@linux.dev>

commit c9ef606bc68a7bbbaa5fc9cef968a5226c12a283 upstream.

A BPF program attached to a perf event gets a struct
bpf_perf_event_data, and reading its addr field turns into a load from
the perf_sample_data the sample is being assembled in. The verifier
allows that load no matter which fields the event samples.

perf_sample_data_init() used to store the address unconditionally, so
the program read 0 when there was none. To touch fewer cachelines, it
now stores the address only when it is non-zero, and
perf_prepare_sample() fills it in only when the event samples it
(PERF_SAMPLE_ADDR, PHYS_ADDR or DATA_PAGE_SIZE). For all other events,
including context switches, cpu-clock and hardware counters like
cycles, the program reads whatever was left in that stack slot, often a
kernel pointer.

Kernels built with CONFIG_INIT_STACK_ALL_ZERO, the default when the
compiler supports it, mostly hide this by clearing the struct on
function entry. With INIT_STACK_ALL_PATTERN the program reads the fill
pattern instead.

Clear the address before running the program if nobody filled it in,
the same way the SIGTRAP path already checks PERF_SAMPLE_ADDR before
using it. Events without a BPF program are not affected.

Fixes: 7b0846301531 ("perf: Use sample_flags for addr")
Signed-off-by: Usama Arif <usama.arif@linux.dev>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261119211235.99805-3-usama.arif@linux.dev
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/events/core.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -9844,6 +9844,9 @@ static int bpf_overflow_handler(struct p
 	prog = READ_ONCE(event->prog);
 	if (prog) {
 		perf_prepare_sample(data, event, regs);
+		/* bpf_perf_event_data::addr is readable without PERF_SAMPLE_ADDR */
+		if (!(data->sample_flags & PERF_SAMPLE_ADDR))
+			data->addr = 0;
 		ret = bpf_prog_run(prog, &ctx);
 	}
 	rcu_read_unlock();


