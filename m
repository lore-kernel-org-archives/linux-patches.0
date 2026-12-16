Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442273;
	b=ik5bvkd5CgfUbcKOcLC6an0Q0in8vrS4KjNMXMM4ruS6p8Uy77cZjEZ4+MeQAFUtdA40
	 pbR61DzOY07r7fHs/4B5cFNIp30VZn85hvqY3Yj4gFcyT8+xXqasbsA8h2RhGEiApR54o
	 yIkZ1dIELE/KL1xNq0Z110C6wSQKc57Wqg0JLOystmXa6IhNfXkcREgr5X952kz4NEkBz
	 aOhoYF5b0VJ0f+FCcjZe0MGqiqHbkTdxQYgxUz+Mo9EBtNoW1iCi/TZbJQgv4dPqxMuLR
	 bakuUDlK1tkSPYxCqPbGoO9OXxUHhJJRRjzelKywaGIJZHeg80Y05peRFKM0EBVFihA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442273;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HY3eFP8QHJ3U3hNpd2r2X3HoUd6nC8XskjYfAP80MbY=;
	b=ahr6FbDPPf5WyypO3cXTXPzPrMNJt3CSbpMjogoAp5lO7453b3wCokxRgk7cp2Gjo8yi
	 Bpiz3UKhgantT6+ainjMFE6Lq2TQ8be5j3yPbhtwWLCjBQn5p6TVMYxtuZceeCqiv97p4
	 TjovtiDqa/V2EEnkgBh8BduMhLl9SzyeyWZtwh6VTWrlzHvFq8BGTRx6jFXbvaQjLfoPf
	 Ld2MReGr2UF1sjcUhQzXEFneHXgaFsWaBQ4ZwEiInTZRxhMTXo27WzcESbiqkZ6aVdORo
	 7NtFJ8tD5Q0Cof5t4ZJkLnTicip9eF7NbF1yJvoRd2bL1Zuas+QzF5QZIWoC3rhQq0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="0g/7D7UD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E48606A31D;
	Wed, 16 Dec 2026 17:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0g/7D7UD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04FDB1F00936;
	Wed, 16 Dec 2026 17:31:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442273;
	bh=HY3eFP8QHJ3U3hNpd2r2X3HoUd6nC8XskjYfAP80MbY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0g/7D7UDnUDG/RK/LZzIh0ZjYass/KmZ9AeHhfXApYnYabrK5vN3JmitWLp20D9/V
	 ZVx8xY2u98UClGEjKEaA2rGlncUJkIB3hqlQ/A2qj6665G/FDLodDp1rOQruupKAH2
	 nfcPuDlKcR4tVvh918Bynkwcn0qQoWo3ojPVhl+g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anfernee Cao <anferneemelokc5@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 723/747] pmdomain: core: clear states after freeing them
Date: Wed, 16 Dec 2026 15:53:13 +0100
Message-ID: <20261216145324.692182248@linuxfoundation.org>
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

From: Anfernee Cao <anferneemelokc5@gmail.com>

commit 831f98ccaebdb71649519eea75094f16a633fc89 upstream.

genpd_free_data() frees the genpd power states through the ->free_states()
callback, but leaves genpd->states and genpd->state_count pointing at the
freed memory.

Providers that allocate the states themselves hand them over to genpd by
setting ->free_states().  When they fail after genpd has taken over, they
still run their own free helper, as psci_pd_init() and the RISC-V SBI idle
driver do:

    remove_pd:
            pm_genpd_remove(pd);  /* frees states via ->free_states() */
    ...
            dt_idle_pd_free(pd);  /* frees them again */

The second call dereferences the freed states array and frees it again,
causing a use-after-free and a double free.

Clear genpd->states and genpd->state_count once the states have been
freed, so that a later free helper becomes a no-op.

This issue was found by manual code inspection.

Fixes: 9d976d6721df ("cpuidle: Factor-out power domain related code from PSCI domain driver")
Cc: stable@vger.kernel.org # v5.18+
Signed-off-by: Anfernee Cao <anferneemelokc5@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/core.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -2246,8 +2246,11 @@ static void genpd_free_data(struct gener
 		ida_free(&genpd_ida, genpd->device_id);
 	if (genpd_is_cpu_domain(genpd))
 		free_cpumask_var(genpd->cpus);
-	if (genpd->free_states)
+	if (genpd->free_states) {
 		genpd->free_states(genpd->states, genpd->state_count);
+		genpd->states = NULL;
+		genpd->state_count = 0;
+	}
 	kfree(genpd->gd);
 }
 


