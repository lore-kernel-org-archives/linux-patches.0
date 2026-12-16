Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436265;
	b=OLmSfY3sMDFipO/0tY7YD7qJOaN6vZETEWir2UlAQs474fg7JZAH43OnqVmKyU9U2Zek
	 GbNlSJvQ30K7797dzmM0Esf3mU2S/Z47MBZMAD2glcVFZC2VgRciwwkQbChOC3Wmhx1ND
	 W7+sYXasXZiFq7c4z8Uow8+Lz9T2vUjDuLv2x/KYetOT5nQEOXG2nQYRuX8lgl3WT/bL5
	 2iN9ZiWYoNNJVLp5G6d03ynpOtXpNvs15Ar3Xko5NZCbVoplf2EuDfmpN35MdLibIu+If
	 1KI7hkssdjEe35zjXb5wVD1h9WI1TnqWXlb90FwAu7h9Ahj6R7nONMNsCYGB4cJhAgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436265;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GijNOg3jH8uSnxycrt3BiLwFmq14KyPLj8qG5hpIVQE=;
	b=17Q/sZdTfr9wg+oBeON6Z/OTFJEScePyXKSsNSc7G9LP3p1qN/EauNPniPZTharOUYaj
	 dT4/mrsjLbI5EXCwv+8Lc8aUvj5nN6RRZUccXVF51tLojukZ3yd+ikKmpISInalLC5qn5
	 a5NWNoKx+PviKoj7ss1MPg30A75hbWK2+c1R7GUgmueIw2s4hkys9x+M6Dm7hm0D87tO5
	 vAzR4Nu5KFtZy6Rm4dl4fzzQxxkUUqTmIeXNfwQmzpgkQRkyt5jYOpkUAFvDd4kdWOd9k
	 n+ymvhP828WvS2ALrwlQMVDA2ZxPXCgE7v7IIO0PAnCG85BwJRoQKP980QVL97EzM4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i0irNiQ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18FF606A329;
	Wed, 16 Dec 2026 15:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i0irNiQ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34B6A1F00936;
	Wed, 16 Dec 2026 15:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436265;
	bh=GijNOg3jH8uSnxycrt3BiLwFmq14KyPLj8qG5hpIVQE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i0irNiQ26UJUjsgKqMFI0A2W218fVei/YD66E6hSEcF8AJCBUJ91mXowVZEDyLFu+
	 4ujcwWI9VbYo0WbBSiaa9Jmcbx0CRDw7VP+FFioznT+ll/2JdmqrbrxXQUkaMpWOgS
	 u86zp5IxzyPw5qcA79frNhYtW7X1DD8nDwX9MYtI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anfernee Cao <anferneemelokc5@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0995/1124] pmdomain: core: clear states after freeing them
Date: Wed, 16 Dec 2026 15:52:16 +0100
Message-ID: <20261216145407.709989125@linuxfoundation.org>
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
@@ -2356,8 +2356,11 @@ static void genpd_free_data(struct gener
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
 


