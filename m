Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868473;
	b=WHCHTmUXZQahg5HtueTNtQlMJMuSy/JOX800lLocxkgzTZLKafQe/86y90sd8eIRsUEg
	 JrRnLE56QQRaVKxw1+ia+w3nzIJRUozNMmu8Kd2H6CsC4DAo7I+ZYKioosawC9NucZbAx
	 ZxTjxJrkNKhYgWHiMvYh0lpXs0pE4wP5Aj3yKG+giJUBYgLyyywcCoWDE+l/pEaMQNfvw
	 qZ87P1NTlF/9xyDcnnXrWZsydGnvYUiREm2IOQfGNla+4ugxnUvVpCrGPsVGF2j4OSR2X
	 DgruvuHVmmGJMgcOCTO4KHJDYA68G2GPIco7v/3iWh5GV5L8fu97tAGfSeEknwqQXnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868473;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OGLH/xu36KjZSJyGdV8J823q9kZW5rHE/h+LsHBcugM=;
	b=ClKnyHGJA398l8zmCVKD7EufAvhmeioezyv9sUrOcfD1z5Q+4G8z889JXd4zQiVSkrQI
	 qADalCGLvPzX9TxeDEYcxQ5UpIC8O0WsexcPcnN4zbvZrYQn7JL4cJ/SpshQBMavEI7AQ
	 TbpaPmYH29eNPefwxo0Ui1s7QW39R7XSJa+nkCFHV4Uc2M6F5ySSwbjLElPDsbbOBgjx8
	 8pMv6PaXBh7K2ejxVLFSm5l12s7Z9x8HOeDRmnLgzrqVg0fDV3aibWAXQe1x4OxZTES5S
	 GDx+1k5+K9EHgXc/9V14tf0wrYUY6kmHJN+tzb103wOuPIRYz+hHHRY0hIxbNI0uQgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y4Uq+Sg0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9238D606A333;
	Mon, 21 Dec 2026 15:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y4Uq+Sg0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0C381F000DA;
	Mon, 21 Dec 2026 15:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868473;
	bh=OGLH/xu36KjZSJyGdV8J823q9kZW5rHE/h+LsHBcugM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y4Uq+Sg0s7ZwciUxjniHZAKOoYcs1MKnhanjKk8Q8/3mEUDyI7JkG3iV603R8aLKu
	 VT2kr2NFu7bq3w7qeK2KaKRe8yGpCI32vowWCYHj8ERz1FrwsNgoX0T9BtRo6S2Omx
	 BC+XBnkgUqKMrx0BNAMmF6QZPy2bvGQ8JRGytm/I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hungyu Lin <dennylin0707@gmail.com>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH 7.3 012/359] can: gw: reject frame format changes in UID updates
Date: Mon, 21 Dec 2026 16:48:32 +0100
Message-ID: <20261221155106.291899724@linuxfoundation.org>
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

From: Hungyu Lin <dennylin0707@gmail.com>

commit 0fba90969c68e1831ca8e3502a4a00a80033dd42 upstream.

UID updates replace only the modification rules of an existing gateway
job. The job keeps its original flags and hop limit, while cgw_parse_attr()
selects modification functions using the flags supplied with the update.
A request that changes CGW_FLAGS_CAN_FD can therefore install CAN FD data
operations on a Classical CAN job.

As in cgw_remove_job(), require both the flags and the hop limit to match
when updating a job by UID. Changes to either setting are ineffective
because the job keeps its original settings.

Fixes: 456a8a646b25 ("can: gw: add support for CAN FD frames")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Acked-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261205094741.38176-1-dennylin0707@gmail.com
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/can/gw.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/net/can/gw.c
+++ b/net/can/gw.c
@@ -1123,7 +1123,9 @@ static int cgw_create_job(struct sk_buff
 				continue;
 
 			/* interfaces & filters must be identical */
-			if (memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
+			if (gwj->flags != r->flags ||
+			    gwj->limit_hops != limhops ||
+			    memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
 				err = -EINVAL;
 				goto out_free_cf;
 			}


