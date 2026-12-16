Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442348;
	b=nNFjXsQnISGPxWGthQc+Z5UZLoxW+/EiWfx1YEH+Ad1jHuP7vimkzLiym/qkk+rm4yNo
	 ANkA1I7D/jS2h2uhkt6ZEoSklnQOelZZ09Ohf2OP/dAXW8sGmZUfi21oSN+781l1nrU3u
	 e+KIihmvp5GfAURMjgFHfhnUDq/0XuVyoTnJqrOfvQU+e8zLbP/e9rA28ug9dpom92DDW
	 OnhbGRZ+3+y+y6wdB7WF8kNMKG6DW9Ofw1RDdUlXh9fTfydlA7Lyge0rCeY/QZQ2vinOm
	 J1yBx+84YemnlNKVig149iKC4U7PjSWeS1AT5jhlBQQmanoFZTlZvsbFb+60M6K/E6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442348;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6tJI84GIl0IfXlUQ+qDDEOma1OJMGFrRaXs6uWo9/Tk=;
	b=3TVHEc2gXA5gKBV00WNZr6qrSWgYeFN35Md5upVFZBfp+DsducaeT3AwY/PTU4aOBysb
	 Hqaws6N3EStneVa2/lhK37aCoMeNYEaOidMTCSylzKaMrWRsfDawtOFKUjPj/GIYsZ+bO
	 IovRRsueAqiooffW9eMHmwQ7HYBXfTZeuxvGn/eD1whhrpJmJbzkV1Q8O9aVEjDyzIWLu
	 8hukCj50ikwNcwA78dfRb19RYriONW8v3BC2N3crX+YBLjkCxISSxzfAn2FSrJseURFsp
	 caGkjUJz2YR+7LA1CabTh4btKPrcfzhEj3r54Bs5hfKQoRYKBswA8fP0CztauwKDsuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="loBxT/PN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8436606A31D;
	Wed, 16 Dec 2026 17:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=loBxT/PN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3509A1F00936;
	Wed, 16 Dec 2026 17:32:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442348;
	bh=6tJI84GIl0IfXlUQ+qDDEOma1OJMGFrRaXs6uWo9/Tk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=loBxT/PNeCst86m7hO+m7sDnyKygUikSs7+QffpSAxYV05K+cU75YS1pAXXrSk2hy
	 DIVEd0YEJSDPJnVkG9CNoVqCUNXro5DXUcF6Wcg/zYkCZmamWlI7bL9b43/JtJNveZ
	 DSCRhPfFsJZ6p8xf56Mhted4Gk7QxVZjYcZVdWBE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hanxiang Xu <xuhx@hust.edu.cn>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 6.12 715/747] perf/core: Cancel hrtimer on perf_pmu_unregister()
Date: Wed, 16 Dec 2026 15:53:05 +0100
Message-ID: <20261216145324.503339171@linuxfoundation.org>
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

From: Peter Zijlstra <peterz@infradead.org>

commit 35fbc5a85891b2550425c7365ee3e011b505760b upstream.

Since perf_pmu_register() initializes the hrtimer, make sure
perf_pmu_unregister() cancels the timer before freeing the memory
it lives in.

Fixes: 9e6302056f80 ("perf: Use hrtimers for event multiplexing")
Reported-by: Hanxiang Xu <xuhx@hust.edu.cn>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/events/core.c |    1 +
 1 file changed, 1 insertion(+)

--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -11953,6 +11953,7 @@ static void perf_pmu_free(struct pmu *pm
 			struct perf_cpu_pmu_context *cpc;
 
 			cpc = *per_cpu_ptr(pmu->cpu_pmu_context, cpu);
+			hrtimer_cancel(&cpc->hrtimer);
 			if (!cpc)
 				continue;
 			if (cpc->epc.embedded) {


