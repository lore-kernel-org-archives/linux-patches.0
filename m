Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436354;
	b=ciq4LB2bF7jmnMVS4iOwrR2gmyUZ1KOf3zKxYenQIyp0pVSY5Tig/pcB7ocyU8pchai7
	 exo1wba7F5hNmpiTRTj0fqUTUhEhmFLCI/gLNU/OrYvtmk8mVmqpAPAxCq80tnScCz6Ex
	 y22KPe71PcL5IfIIFgU1o7SfvFMo6wrZogF6N65wp/637cn40syhwkNKlO94YxiOpgdKV
	 xDnQ+2dEOoTInHX73of0yj+ElrvEfrpFGQ7RSD70Qno41oaN1VsD+a1hVjX2HbGELzaps
	 COSMnEoY4JEtsvTposCBxcMeMGcDYlGa0RQFXdhCjyADTAQJYcExkuOSdGLzx8NlHwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436354;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8ZA6fnfcabJHr9vBhC0N91PCMGYb3Dun+sLPgGFcONk=;
	b=ojt2KorZwVKvYBPV9o6c7b0SBXicaSQXvH9lto0GdQuGEsotVdxjIo9W+tDsfQr9rWD/
	 7en1H596y23z/bLh6yJN7KhAdwxqERpYeghkimh8ipmjhVm3zv6hyl+heXsufsDmGiuka
	 2I4JNyNipDMSvHvZRgblZsMKX0ceKgewmEP/x2bWt/mz7JV5h7mfXb6/emfT5i1bY9yZA
	 C5kwT44HUh4Hr2aT91s6nMQGGLEVb7mO2lWVflTB5F6sGH2cubrslbeIyPPtA6ezL+AVy
	 E0sXvCBYUYh7pnpwY8yxq4gU5DXyyb8BZwn156FICD6LJIn6MiOGupY9oXgMmC83jKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vN8ZXYLN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20842606A320;
	Wed, 16 Dec 2026 15:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vN8ZXYLN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EC0C1F00936;
	Wed, 16 Dec 2026 15:52:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436354;
	bh=8ZA6fnfcabJHr9vBhC0N91PCMGYb3Dun+sLPgGFcONk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vN8ZXYLNH11niqtCUeUJ4Gv1rScJYtEo2R2FRQjvAGE877a3lstA9yd75w4O4z7f6
	 EZXENk5aV8vi3N4FN7+aXMQSjihUn7lqfH8Sehcvyiomhlfx3zC7V2gT7dmdN5eCZc
	 6ujGhzuQm3CIK6dXN/GwcXR+7scI2uibkssbrEOo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Usama Arif <usama.arif@linux.dev>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 7.3 0988/1124] perf/core: Dont let BPF programs read an uninitialized sample address
Date: Wed, 16 Dec 2026 15:52:09 +0100
Message-ID: <20261216145407.543020134@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -10853,6 +10853,9 @@ static int bpf_overflow_handler(struct p
 	prog = READ_ONCE(event->prog);
 	if (prog) {
 		perf_prepare_sample(data, event, regs);
+		/* bpf_perf_event_data::addr is readable without PERF_SAMPLE_ADDR */
+		if (!(data->sample_flags & PERF_SAMPLE_ADDR))
+			data->addr = 0;
 		ret = bpf_prog_run(prog, &ctx);
 	}
 	rcu_read_unlock();


