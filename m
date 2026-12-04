Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389516;
	b=nN7MuIjXMpktOnUPZdCMSrxZhPHBiOxcMzgnEFNsRme6NzfhB3V+cgYJGCFqLyYJiH2r
	 Q0k+CqRnThmoHq28fdSB50CfrSs6ZxwfPmGJHweWdMTeygP4pkgrpR3LduT0OSGJamYFB
	 fCwMG+buUyu1WgE+b7lCgU7cLMhG0atMrEHHF8zHWpOfp7vf+VbFt0SNRYvlUijO483MD
	 MdvOburOCB+qCMdJNFBevmdldhb36sx+px/9vmwBKMe6KwP70u35q9WlvGt8mRviJyaAt
	 C4BcB9o9ZRQB3l4MtSTtYB53AG3SfQi5UUUIKhRrjbFdtpiCS3dv9atBWx49nq5a1ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389516;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oP4mTozoql4xCSd7ySqlraspmgD7Hw3BfYENW9iKq5E=;
	b=DAOdrT42mO5+VCbBRbl1Jrlyzce5L2An6dqSJfq/ZrR00bk9OJtNZ2/KKS3y+q5XVZf+
	 9rbf4iMXZXPmfkUBjVVLJOu1wZZUvcZng8twRFLLUdF98nIocFvauOU3kkJX98liz3loa
	 l7o91hfTXX2mze1u3P3ndXPgcEGE8hoHWGqXK17R9LFwsD7Ia5xIA+GEWPmHR75saNb1w
	 JdV2Onn/MxK08YXML4OWZHHtFTW+KXPApzDUDjdHSjk6DNxBS2CeZfqhmwOFLbfsCl7XP
	 CxiS2Bn5vWnYTSg0Z8f9O0QPDx/s6gxMYJfG2p5UewxksfQ+ygJf8eLzJIW2kYPlXkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Rar92L1b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12ED606A322;
	Fri,  4 Dec 2026 13:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Rar92L1b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1256D1F0092C;
	Fri,  4 Dec 2026 13:05:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389516;
	bh=oP4mTozoql4xCSd7ySqlraspmgD7Hw3BfYENW9iKq5E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rar92L1bDTgAUW6f6eQl1U3qfrmHYk5LHfhXmPd7ep5bQhZ9dCNFOdhp5X1j6GSX+
	 1WJSEZGVVZWJChRQU1PbRV7wtbnaf52aST1LwYYg24hqIbM93CMVAz46N1dwvBHYbT
	 NdT81h16qQBaHX6RTrSRFrZNyQMSZESDUepp33ac=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.1 0981/1059] scsi: rdac: Keep the error status when controller lookup fails
Date: Fri,  4 Dec 2026 19:08:32 +0900
Message-ID: <20261204100709.414401808@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit 46846939d5f33c9333612662c52475f92e753407 upstream.

initialize_controller() records SCSI_DH_RES_TEMP_UNAVAIL when
get_controller() fails, but then overwrites it with SCSI_DH_OK
unconditionally. It therefore reports success with h->ctlr == NULL and
rdac_bus_attach() continues with check_ownership(), which dereferences
h->ctlr:

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  ...
  check_ownership
  rdac_bus_attach

get_controller() only fails when its GFP_ATOMIC allocation fails, so the
crash happens exactly when memory is already scarce.

Only report success after the controller was found and the device was added
to its list.

Fixes: 327825574132 ("scsi_dh_rdac: switch to scsi_execute_req_flags()")
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261026195409354OWEI2b6HO7swSphvv1FOc@zte.com.cn
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/scsi/device_handler/scsi_dh_rdac.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/drivers/scsi/device_handler/scsi_dh_rdac.c
+++ b/drivers/scsi/device_handler/scsi_dh_rdac.c
@@ -450,14 +450,14 @@ static int initialize_controller(struct
 
 		spin_lock(&list_lock);
 		h->ctlr = get_controller(index, array_name, array_id, sdev);
-		if (!h->ctlr)
+		if (!h->ctlr) {
 			err = SCSI_DH_RES_TEMP_UNAVAIL;
-		else {
+		} else {
 			h->sdev = sdev;
 			list_add_rcu(&h->node, &h->ctlr->dh_list);
+			err = SCSI_DH_OK;
 		}
 		spin_unlock(&list_lock);
-		err = SCSI_DH_OK;
 	}
 	return err;
 }


