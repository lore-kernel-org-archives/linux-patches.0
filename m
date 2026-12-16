Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439830;
	b=AuY42l5fhkZVTfJOaXOQLU/5VFFak2Qj92Sga9x/azMKUTkandK+KqJAMEvZ4lekHhPL
	 NGWrPjCgwyLk4Mv87eF/HRZentERM1EI7Nbijce7LJDrNkog7LSAWBttWWArpZ8BnLIH3
	 m+kMuo5ePpleaTkhwLpihPnaRUEkLw7b0CtwAKgpGVtNJrN1wxXhVQykc2Uw3/ktt2OAL
	 11/+B11/+Wvl1qpYlSpGl0SmBrKcfPz/fG4k0613M3I8Ft2W7kwemeS+6xp8svIPe2odr
	 +jQTMci7WJO3PsaUa6GpC0OE2UTNNGTFMYeE4l3OScpFbcLX2AwxIz9Igj92COuoCcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439830;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HyY1HH4DP7moTLnesAIKVbvqzkTkkGDhMwKkYW7ZdnM=;
	b=HV0zGPQtTDCqJDjsDfajUcliPb+ozzaFTxGOi1HKInyNWqha9pOJHJFrYMhj0ck8nJbW
	 rOMp9Ll/kwIT6axRJKWCwNYmWNA6GB04JyBbuLHwSMKhATfLt9ttGO/y6FClLY9sW2KuJ
	 YZGjXJqFZ2I186lh1fcrlIEYG4cHZGH97id72QAT5r07DVUYCALCKI9uin1IgSIe47G/D
	 hdxT2UaN13by2AEH6S4G32hcP8W6TtGxsbwd28KJp+AJGoVN7IJAw9KnE3YJ/uEb/LD+S
	 HLNkiH/Sp3G2tr2XZLvbMTaMoYhS7EZh/+NqZAn/ySeZMVGEknmMxaEdeUhoaH7yP/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1ujWv4YU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AED1606A31D;
	Wed, 16 Dec 2026 16:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1ujWv4YU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE5651F00936;
	Wed, 16 Dec 2026 16:50:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439830;
	bh=HyY1HH4DP7moTLnesAIKVbvqzkTkkGDhMwKkYW7ZdnM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1ujWv4YUS//YPEcepr7uQhXtVKJDSbFe9o9CLU+kZHssKm+A1Ujoo8U3PIAmnXN5W
	 /TUiN2iVBOynedP5EeJ/C8mbjCD0bfUgnjWItUV7jwFoHigCqBW0L990MV3n5WOZ3O
	 OsJDHDz0LeiVbGCdbrbgiMoW8D0NABTRzjAh1QnM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anfernee Cao <anferneemelokc5@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 835/986] pmdomain: core: clear states after freeing them
Date: Wed, 16 Dec 2026 15:51:34 +0100
Message-ID: <20261216145348.936073458@linuxfoundation.org>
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
@@ -2347,8 +2347,11 @@ static void genpd_free_data(struct gener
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
 


