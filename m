Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389502;
	b=rJ/zt24U9CitAPzMV44u6n8PiEmDhf7Jc2cOgpwvG3rIg/DG3blyxUHVpyx9UJfi6MLp
	 f4nknziNrNgvpbsVJvaCMUnvrA4pmTabFJSiSu4jvObtccVYiM54HIVL8RYt/m//6awgW
	 PF3EYYL1v4Di+t24Bq0epsiHg1GTOvl0255u27MCYRgBWYhZP/iP7JKa+3DwNEMaeAk2z
	 cNKuxp/VmJy6iL/CMtdT4Bdk3tLF4EUxOWZrn4A6/MQLxQVS+tz7JlLcLPkGFkWK9A7+1
	 q/jh8O+2CB6bgocG4uSFAkbOSvsgV8M3Q7rZSfKML58/ipbEzPImALaK+VQy4sTt4Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Z5sadDaSdsyox+ETtiTDUUdcAwdoSCpMVoTMOZVo58=;
	b=PqMnddJCDyHqidEOJJlwflbym9A//pPLEYocQQuLne01mOtpG+Mc6dcAungU6NQ4NWyn
	 hjuZS7Yca3gdtv3jlFIvkupxiIRMkSmYmEm0CxxY6Jefgchi+zK3r5EBw8YB2LLhfcArL
	 SmP+e9qeYnU6NcXiQNnLVZJ1UWnEVkAy+Xpmaf3n98HZkvVFmiVxEfNhUnUF6NmCb1sJH
	 uEFuoX6H23gZ0O95UJi7Wk+pIusHV5mMRE4/8IyrPyDYH/8Cy7RsiSmgAKLlB7+IuyMqd
	 E+1Eof1zWBymHfUBKRCUQn795PaXxQFK6x/xGV8p+GpEg09HnbczeEiCi79zpez6a/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lFQYrZQt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098C7606A338;
	Fri,  4 Dec 2026 13:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lFQYrZQt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E33841F000CE;
	Fri,  4 Dec 2026 13:05:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389501;
	bh=5Z5sadDaSdsyox+ETtiTDUUdcAwdoSCpMVoTMOZVo58=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lFQYrZQt5PrdFRyAtUBVwHMryM5O7VBgp18DodtvdvYtZfQbv66QfN3x7k3m5y5yR
	 kFmSGlH8o4ItEej72Pk9fmzJW5wpGchsc32XibkHOd7N22P8zDqLlBVFYen2H251JB
	 u+s8tUWtrMG/ZeIv2Pn/fBf5eavTV+/hoPU2M14E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ciro Iriarte <ciro.iriarte+software@gmail.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.1 1013/1059] scsi: target: core: Parse APTPL res_type and res_scope as hex
Date: Fri,  4 Dec 2026 19:09:04 +0900
Message-ID: <20261204100710.220485871@linuxfoundation.org>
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

From: Ciro Iriarte <ciro.iriarte+software@gmail.com>

commit 08f08a6d49efc422258edba802faa4fc7677309e upstream.

core_scsi3_update_aptpl_buf() saves the reservation holder's type and scope
to the APTPL metadata file as zero-padded hex ("res_type=%02x",
"res_scope=%02x"), but target_pr_res_aptpl_metadata_store() reads them back
with "%d" tokens and match_int(), which parse with base 0. A leading zero
selects octal, so match_token() parses only the "0" of "res_type=08", the
trailing "8" makes the token not match, and the field is ignored as
unknown. An Exclusive Access - All Registrants holder (type 0x8) is left
with type 0 and the write fails with -EINVAL and

  Illegal PR type: 0x00 for reservation holder

Userspace that restores APTPL state by writing the saved records back to
pr/res_aptpl_metadata (rtslib-fb does this when it recreates a storage
object) therefore loses every type 8 reservation across a target restart,
and with rtslib the storage object creation fails. The other valid types
(1, 3, 5, 6, 7) and scope 0 only work because their octal and decimal
values coincide.

Keep the on-disk format and parse both fields as hex. The valid type and
scope values have the same hex and decimal representation, so records
written in decimal by hand keep working.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
Link: https://patch.msgid.link/ea903e6c-09b5-4a11-80e8-6e1387f39ef5@gmail.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/target/target_core_configfs.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/drivers/target/target_core_configfs.c
+++ b/drivers/target/target_core_configfs.c
@@ -1956,8 +1956,8 @@ static match_table_t tokens = {
 	{Opt_initiator_sid, "initiator_sid=%s"},
 	{Opt_sa_res_key, "sa_res_key=%s"},
 	{Opt_res_holder, "res_holder=%d"},
-	{Opt_res_type, "res_type=%d"},
-	{Opt_res_scope, "res_scope=%d"},
+	{Opt_res_type, "res_type=%x"},
+	{Opt_res_scope, "res_scope=%x"},
 	{Opt_res_all_tg_pt, "res_all_tg_pt=%d"},
 	{Opt_mapped_lun, "mapped_lun=%u"},
 	{Opt_target_fabric, "target_fabric=%s"},
@@ -2059,13 +2059,13 @@ static ssize_t target_pr_res_aptpl_metad
 			res_holder = arg;
 			break;
 		case Opt_res_type:
-			ret = match_int(args, &arg);
+			ret = match_hex(args, &arg);
 			if (ret)
 				goto out;
 			type = (u8)arg;
 			break;
 		case Opt_res_scope:
-			ret = match_int(args, &arg);
+			ret = match_hex(args, &arg);
 			if (ret)
 				goto out;
 			break;


