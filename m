Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439810;
	b=FuXyOBaOpNUYbUuOMQa1oOOcS7yvg/TQtOwb3WXBSVOSLMAKobPVs2IZSC2YVPGagiI6
	 cMa3gAnVzwZ/IFj9AF2RzrRYprv70Umw2v5KD193gg5Ad6M0PCqlHew7h86QjgeldIkE9
	 xDlCXn2fiqGsVhzbYF0OhhdGwZU6cavF5HzUbO64rg7YQ53nSLCHCZ/E4pWObvKeTmvq+
	 80XZ1FcAYIq0fipdZCI2Ua14nH6wskIL7kryoiyZ0BgdhYbvGju7+ajyACxdzPE6Y57oU
	 eT4Fb9ZVyJoe0ogZgb7Gtnhh/VWtnwHzkMU5RAp9WZu1g/ImGPiaGzaU1YUykR94lEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439810;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0q2dziBG/PCbD0egikOqjlXbDOy4t1vFk6r0R5ludpg=;
	b=QgjI5cFM/GN5eVnH3+mbnuCBAwjdFuFQm/0A5+0KwdZc80hT1/v4YdYk9ybnuRTWCcdl
	 T1NBi+I1UU3InuRubrQ/JjS4KfvXxpPPzZOOxt5CCJWh9JcxwWq0N+PePuEQNkCBifPjO
	 3gtpF25JzoIc42lkYZyF+1a7GSnuBnK+UMH1CPzVqN/EpQBRCnwa5h01UL/C2X7J22cSi
	 pWuk7Ea7U6TPPqXokRTEBQJ3N1ZJE5ITctogkrXGgQAfTo6ATetoul8e3APjzRivChq9Y
	 hGLHqfW5Y5E0Eto+IdYCPELKxpFkgHMZj0MFpQPcCnOas9XL3iOjDoDidUpXPg3mshQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GSUnCroy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31A0606A31D;
	Wed, 16 Dec 2026 16:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GSUnCroy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24B421F00936;
	Wed, 16 Dec 2026 16:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439810;
	bh=0q2dziBG/PCbD0egikOqjlXbDOy4t1vFk6r0R5ludpg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GSUnCroy7ef50B5gfBgkOcmWpik6V9FnzXP9SgZ7RFMIH5HUU/w9Ai3gzIZRhyBLR
	 Uhx3K9hnS6odwG/mR0+ghhT7+1xrXtzKnsoD8azzvEb8V+D4s+UfLOmTwOmcyTJRZs
	 BKYi7DDaF/vZMyvodugzv/xCDfXu2Rj7o7g9fVLM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Usama Arif <usama.arif@linux.dev>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 6.18 828/986] perf/core: Dont let BPF programs read an uninitialized sample address
Date: Wed, 16 Dec 2026 15:51:27 +0100
Message-ID: <20261216145348.770452530@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -10676,6 +10676,9 @@ static int bpf_overflow_handler(struct p
 	prog = READ_ONCE(event->prog);
 	if (prog) {
 		perf_prepare_sample(data, event, regs);
+		/* bpf_perf_event_data::addr is readable without PERF_SAMPLE_ADDR */
+		if (!(data->sample_flags & PERF_SAMPLE_ADDR))
+			data->addr = 0;
 		ret = bpf_prog_run(prog, &ctx);
 	}
 	rcu_read_unlock();


